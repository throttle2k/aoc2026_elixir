defmodule Day07.LavaFlows do
  @moduledoc """
  Advent of Code 2026, day 7: Lava Flows.

  The location instructions place named 2D locations in one of three ways:
  at absolute coordinates (`A is at 123,456`), at a signed offset from another
  location (`B is -2,+8 from A`), or halfway between two other locations
  (`C is between A and B`). A location may be placed by more than one
  instruction, and some instructions refer to locations that are never placed.

  Part 1 returns the coordinates of the `SHOVEL` as `"X,Y"`. Every location it
  depends on is placed, so it is resolved by following the instructions from
  the shovel, ignoring all the unrelated ones.

  Part 2 returns, in the same format, the coordinates of the location named
  `X`, which no instruction places. Each instruction is read as a linear
  equation between locations, the same on both axes up to its constant term,
  and every location but `X` is eliminated with integer arithmetic until an
  equation involving `X` alone is left.
  """

  @spec part1() :: String.t()
  @spec part1(String.t()) :: String.t()
  def part1(input \\ read_input()) do
    input
    |> parse()
    |> Map.new()
    |> fetch_and_evaluate("SHOVEL")
    |> format_coords()
  end

  @spec part2() :: String.t()
  @spec part2(String.t()) :: String.t()
  def part2(input \\ read_input()) do
    input
    |> parse()
    |> Enum.map(&to_equation/1)
    |> gaussian_elimination("X")
    |> format_coords()
  end

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day07/input.txt")
    |> File.read!()
  end

  defp parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&parse_line/1)
  end

  defp parse_line(line) do
    [id, placement] = String.split(line, " ", parts: 2)
    placement = parse_placement(placement)
    {id, placement}
  end

  defp parse_placement("is at " <> coords) do
    placement =
      coords
      |> String.split(",")
      |> Enum.map(&String.to_integer/1)
      |> List.to_tuple()

    {:is_at, placement}
  end

  defp parse_placement("is between " <> locations) do
    placement =
      locations
      |> String.split(" and ")
      |> List.to_tuple()

    {:is_between, placement}
  end

  defp parse_placement("is " <> relative_position) do
    [relative_distance, location] = String.split(relative_position, " from ")

    placement =
      relative_distance
      |> String.split(",")
      |> Enum.map(&String.to_integer/1)
      |> List.to_tuple()

    {:is_relative, {placement, location}}
  end

  defp evaluate(_tree, {:is_at, placement}), do: placement

  defp evaluate(tree, {:is_between, {a, b}}) do
    {a_x, a_y} = fetch_and_evaluate(tree, a)
    {b_x, b_y} = fetch_and_evaluate(tree, b)
    {div(a_x + b_x, 2), div(a_y + b_y, 2)}
  end

  defp evaluate(tree, {:is_relative, {{dx, dy}, from}}) do
    {from_x, from_y} = fetch_and_evaluate(tree, from)
    {from_x + dx, from_y + dy}
  end

  defp fetch_and_evaluate(tree, location) do
    evaluate(tree, Map.fetch!(tree, location))
  end

  defp to_equation({id, {:is_at, {x, y}}}) do
    %{coefficients: %{id => 1}, constant: {-x, -y}}
  end

  defp to_equation({id, {:is_between, {a, b}}}) do
    %{coefficients: %{id => 2, a => -1, b => -1}, constant: {0, 0}}
  end

  defp to_equation({id, {:is_relative, {{dx, dy}, from}}}) do
    %{coefficients: %{id => 1, from => -1}, constant: {-dx, -dy}}
  end

  defp gaussian_elimination([], id) do
    raise ArgumentError, message: "The variable #{id} cannot be determined"
  end

  defp gaussian_elimination([pivot | rest] = equations, id) do
    case Enum.find(equations, &only_variable?(&1, id)) do
      nil ->
        var = find_first_valid_variable(pivot, id)

        rest
        |> Enum.map(fn %{coefficients: coeff} = eq ->
          if Map.has_key?(coeff, var) do
            substitute(eq, pivot, var)
          else
            eq
          end
        end)
        |> Enum.reject(fn %{coefficients: c} -> map_size(c) == 0 end)
        |> gaussian_elimination(id)

      solution ->
        %{coefficients: coeff, constant: {kx, ky}} = solution
        c = Map.fetch!(coeff, id)
        {div(-kx, c), div(-ky, c)}
    end
  end

  defp substitute(
         %{coefficients: e_coeff, constant: {cex, cey}},
         %{coefficients: p_coeff, constant: {cpx, cpy}},
         variable
       ) do
    e = Map.fetch!(e_coeff, variable)
    p = Map.fetch!(p_coeff, variable)
    upd_e_coeff = Map.new(e_coeff, fn {name, c} -> {name, c * p} end)
    upd_p_coeff = Map.new(p_coeff, fn {name, c} -> {name, c * -e} end)

    upd_coeff =
      upd_e_coeff
      |> Map.merge(upd_p_coeff, fn _name, val_e, val_p ->
        val_e + val_p
      end)
      |> Map.reject(fn {_name, c} -> c == 0 end)

    upd_constant = {p * cex - e * cpx, p * cey - e * cpy}
    %{coefficients: upd_coeff, constant: upd_constant}
  end

  defp only_variable?(%{coefficients: coeff}, id) do
    map_size(coeff) == 1 and Map.has_key?(coeff, id)
  end

  defp find_first_valid_variable(%{coefficients: coeff}, id) do
    coeff
    |> Enum.find(fn {name, _coefficient} -> name != id end)
    |> elem(0)
  end

  defp format_coords({x, y}) do
    "#{x},#{y}"
  end
end
