defmodule Day06.ObscuredAirfield do
  @moduledoc """
  Advent of Code 2026, day 6: Obscured Airfield.

  The airfield lights form a square grid in which each light is wired to its
  orthogonal neighbours. The input is a manual whose lines read `ID-ID,ID,...`:
  a light followed by some of the lights it is wired to. Wires have no
  direction, each one may be listed from either end, and a light may have no
  line of its own. Part 1 finds the ID of the light in the middle of the grid.

  Part 2 lays the grid out on a plane, with wired lights one unit apart, and
  rotates or flips it so that three given lights land on given coordinates. It
  returns the coordinates of another light as `"X,Y"`.
  """

  @interior_connections 4
  @corner_connections 2
  @placements %{1 => {47, 30}, 2 => {29, 59}, 3 => {56, 35}}

  @typedoc "A light's ID."
  @type light_id :: non_neg_integer()

  @typedoc "Coordinates on the plane, as `{x, y}`."
  @type coordinates :: {integer(), integer()}

  @spec part1() :: non_neg_integer()
  @spec part1(String.t()) :: non_neg_integer()
  def part1(input \\ read_input()) do
    input
    |> parse_lights()
    |> find_center()
  end

  @spec part2() :: String.t()
  @spec part2(String.t()) :: String.t()
  @spec part2(String.t(), %{light_id() => coordinates()}) :: String.t()
  @spec part2(String.t(), %{light_id() => coordinates()}, light_id()) :: String.t()
  def part2(
        input \\ read_input(),
        placements \\ @placements,
        light_id \\ 2026
      ) do
    lights_map = parse_lights(input)
    coordinates = layout(lights_map)

    {orientation_fn, offset} = find_orientation(coordinates, placements)

    coordinates
    |> Map.fetch!(light_id)
    |> orientation_fn.()
    |> translate(offset)
    |> format_coordinates()
  end

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day06/input.txt")
    |> File.read!()
  end

  defp parse_lights(input) do
    input
    |> String.split()
    |> Enum.flat_map(&parse_line/1)
    |> Enum.reduce(%{}, fn {id, neighbour}, lights_map ->
      Map.update(lights_map, id, MapSet.new([neighbour]), &MapSet.put(&1, neighbour))
    end)
  end

  defp parse_line(line) do
    [id, connected_ids] = String.split(line, "-")

    id = String.to_integer(id)

    for connected <- String.split(connected_ids, ","),
        connected = String.to_integer(connected),
        pair <- [{id, connected}, {connected, id}],
        do: pair
  end

  defp find_center(lights_map) when map_size(lights_map) == 1 do
    [center_id] = Map.keys(lights_map)
    center_id
  end

  defp find_center(lights_map) do
    lights_map
    |> border_lights()
    |> remove_border(lights_map)
    |> find_center()
  end

  defp border_lights(lights_map) do
    for {light, neighbours} <- lights_map,
        MapSet.size(neighbours) < @interior_connections,
        into: MapSet.new(),
        do: light
  end

  defp remove_border(border_lights, lights_map) do
    for {light, neighbours} <- lights_map,
        not MapSet.member?(border_lights, light),
        into: %{},
        do: {light, MapSet.difference(neighbours, border_lights)}
  end

  defp layout(lights_map) do
    side = round(:math.sqrt(map_size(lights_map)))
    [corner | other_corners] = corners(lights_map)
    distances_from_first_corner = distances_from(lights_map, corner)
    second_corner = pick_second_corner(side, other_corners, distances_from_first_corner)
    distances_from_second_corner = distances_from(lights_map, second_corner)

    coordinates_map(lights_map, side, distances_from_first_corner, distances_from_second_corner)
  end

  defp corners(lights_map) do
    for {light, neighbours} <- lights_map,
        MapSet.size(neighbours) == @corner_connections,
        do: light
  end

  defp distances_from(lights_map, start) do
    traverse(start, lights_map, %{start => 0}, [])
  end

  defp traverse(from, lights_map, distance_map, queue) do
    neighbours =
      lights_map
      |> Map.fetch!(from)
      |> Enum.reject(&Map.has_key?(distance_map, &1))

    previous_distance = Map.fetch!(distance_map, from)

    updated_distance_map =
      Enum.reduce(neighbours, distance_map, &Map.put(&2, &1, previous_distance + 1))

    case Enum.concat(queue, neighbours) do
      [] ->
        updated_distance_map

      [next | rest] ->
        traverse(next, lights_map, updated_distance_map, rest)
    end
  end

  defp pick_second_corner(side, corners, distances_from_first_corner) do
    other_corner_distance = side - 1

    Enum.find(corners, fn corner_id ->
      Map.fetch!(distances_from_first_corner, corner_id) == other_corner_distance
    end)
  end

  defp coordinates_map(lights_map, side, distances_from_a, distances_from_b) do
    for id <- Map.keys(lights_map),
        into: %{},
        do: {id, coordinates(id, side, distances_from_a, distances_from_b)}
  end

  defp coordinates(id, side, distances_from_a, distances_from_b) do
    a = Map.fetch!(distances_from_a, id)
    b = Map.fetch!(distances_from_b, id)
    x = div(a - (b - side + 1), 2)
    y = div(a + (b - side + 1), 2)
    {x, y}
  end

  defp find_orientation(coordinates, placements) do
    orientations()
    |> Enum.find_value(fn orientation_fn ->
      offset = offset(coordinates, orientation_fn, placements)

      if check_placements(coordinates, orientation_fn, offset, placements) do
        {orientation_fn, offset}
      end
    end)
  end

  defp check_placements(coordinates, orientation_fn, offset, placements) do
    placements
    |> Enum.all?(fn {id, placement} ->
      prospect =
        coordinates
        |> Map.fetch!(id)
        |> orientation_fn.()
        |> translate(offset)

      prospect == placement
    end)
  end

  defp translate({x, y}, {dx, dy}), do: {x + dx, y + dy}

  defp offset(coordinates, orientation_fn, placements) do
    {id, {placement_x, placement_y}} = Enum.at(placements, 0)

    {prospect_x, prospect_y} =
      coordinates
      |> Map.fetch!(id)
      |> orientation_fn.()

    {placement_x - prospect_x, placement_y - prospect_y}
  end

  defp orientations do
    [
      fn {x, y} -> {x, y} end,
      fn {x, y} -> {-x, y} end,
      fn {x, y} -> {x, -y} end,
      fn {x, y} -> {-x, -y} end,
      fn {x, y} -> {y, x} end,
      fn {x, y} -> {-y, x} end,
      fn {x, y} -> {y, -x} end,
      fn {x, y} -> {-y, -x} end
    ]
  end

  defp format_coordinates({x, y}) do
    "#{x},#{y}"
  end
end
