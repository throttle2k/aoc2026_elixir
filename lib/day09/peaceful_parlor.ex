defmodule Day09.PeacefulParlor do
  @moduledoc """
  Advent of Code 2026, day 9: Peaceful Parlor.

  The input is a sketch of a mainboard laid out on a grid: obstructions,
  traces of six shapes (straight or corner) and damaged traces whose shape is
  unknown. Every trace connects in exactly two directions, and a connection
  only exists when both tiles point at each other; obstructions and the edge
  of the board accept none.

  Each damaged trace keeps the shapes that agree with all four neighbours,
  where a neighbour still damaged rules nothing out. A damaged trace left
  with a single shape takes it, and its damaged neighbours are checked again,
  until no damaged trace is left to check.

  Part 1 adds up the print time of every known trace: the base time of its
  shape multiplied by a position factor of `1 + row + 1000 * column`.

  Part 2 repairs the whole board so that all traces form one closed loop.
  Deduction alone stalls, so a backtracking search takes over: it picks the
  damaged trace with the fewest possible shapes, the topmost and then
  leftmost on a tie so that choices stay close together, tries each shape and
  deduces again from its neighbours. A branch dies when a damaged trace is
  left with no shape, or when the traces just fixed close a loop that leaves
  other tiles out; a loop through every tile is the repaired board.
  """

  @shapes [
    :vertical_trace,
    :horizontal_trace,
    :corner_below_right,
    :corner_below_left,
    :corner_above_right,
    :corner_above_left
  ]

  @spec part1() :: non_neg_integer()
  @spec part1(String.t()) :: non_neg_integer()
  def part1(input \\ read_input()) do
    input
    |> parse()
    |> deduce()
    |> time_to_print()
  end

  @spec part2() :: non_neg_integer()
  @spec part2(String.t()) :: non_neg_integer()
  def part2(input \\ read_input()) do
    circuit =
      input
      |> parse()
      |> deduce()

    total_traces =
      Enum.count(circuit, fn {_pos, tile} -> tile != :obstruction end)

    circuit
    |> complete_traces(total_traces)
    |> elem(1)
    |> time_to_print()
  end

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day09/input.txt")
    |> File.read!()
  end

  defp parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.with_index()
    |> Enum.reduce(%{}, &parse_line/2)
  end

  defp parse_line({line, row}, acc) do
    line
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.reduce(acc, fn {tile, col}, acc -> Map.put(acc, {row, col}, parse_tile(tile)) end)
  end

  defp parse_tile("#"), do: :obstruction
  defp parse_tile("."), do: :damaged_trace
  defp parse_tile("|"), do: :vertical_trace
  defp parse_tile("-"), do: :horizontal_trace
  defp parse_tile("F"), do: :corner_below_right
  defp parse_tile("7"), do: :corner_below_left
  defp parse_tile("L"), do: :corner_above_right
  defp parse_tile("J"), do: :corner_above_left

  defp deduce(circuit) do
    queue = for {pos, :damaged_trace} <- circuit, do: pos

    {:ok, new_circuit, _fixed} = deduce(circuit, queue, [])

    new_circuit
  end

  defp deduce(circuit, [], fixed), do: {:ok, circuit, fixed}

  defp deduce(circuit, [next | rest], fixed) do
    if Map.get(circuit, next) == :damaged_trace do
      case valid_tiles(next, circuit) do
        [] ->
          :contradiction

        [tile] ->
          neighbours = damaged_neighbours(circuit, next)

          deduce(Map.replace(circuit, next, tile), neighbours ++ rest, [next | fixed])

        _ ->
          deduce(circuit, rest, fixed)
      end
    else
      deduce(circuit, rest, fixed)
    end
  end

  defp complete_traces(circuit, total_traces) do
    damaged_tiles = for {pos, :damaged_trace} <- circuit, do: pos

    if Enum.empty?(damaged_tiles) do
      if single_loop?(circuit, total_traces) do
        {:ok, circuit}
      else
        nil
      end
    else
      start = Enum.min_by(damaged_tiles, fn pos -> {length(valid_tiles(pos, circuit)), pos} end)

      start
      |> valid_tiles(circuit)
      |> Enum.find_value(fn possible_tile ->
        try_tile(circuit, start, possible_tile, total_traces)
      end)
    end
  end

  defp try_tile(circuit, start, possible_tile, total_traces) do
    neighbours = damaged_neighbours(circuit, start)

    circuit
    |> Map.put(start, possible_tile)
    |> deduce(neighbours, [])
    |> case do
      {:ok, circuit, fixed} ->
        status = complete_status(circuit, [start | fixed], total_traces)

        case status do
          :open -> complete_traces(circuit, total_traces)
          :broken -> nil
          :closed -> {:ok, circuit}
        end

      :contradiction ->
        nil
    end
  end

  defp damaged_neighbours(circuit, position) do
    for {_direction, pos, :damaged_trace} <- neighbours(position, circuit),
        do: pos
  end

  defp complete_status(circuit, fixed, total_traces) do
    Enum.find_value(fixed, :open, fn pos ->
      case loop_status(circuit, pos, total_traces) do
        :open -> nil
        other -> other
      end
    end)
  end

  defp find_first_trace(circuit) do
    Enum.find_value(circuit, fn {pos, tile} -> if tile != :obstruction, do: pos end)
  end

  defp single_loop?(circuit, total_traces) do
    loop_status(circuit, find_first_trace(circuit), total_traces) == :closed
  end

  defp loop_status(circuit, start, total_traces) do
    direction =
      circuit
      |> Map.fetch!(start)
      |> connections()
      |> hd()

    case traverse(circuit, start, direction, start, 0) do
      :open -> :open
      n when n == total_traces -> :closed
      _ -> :broken
    end
  end

  defp traverse(_circuit, start, _direction, start, steps) when steps > 0, do: steps

  defp traverse(circuit, current, direction, start, steps) do
    next_position = next(current, direction)
    next_tile = Map.fetch!(circuit, next_position)

    if next_tile == :damaged_trace do
      :open
    else
      [next_direction] =
        next_tile
        |> connections()
        |> Enum.reject(fn conn -> conn == opposite(direction) end)

      traverse(circuit, next_position, next_direction, start, steps + 1)
    end
  end

  defp next({row, col}, :above), do: {row - 1, col}
  defp next({row, col}, :below), do: {row + 1, col}
  defp next({row, col}, :left), do: {row, col - 1}
  defp next({row, col}, :right), do: {row, col + 1}

  defp valid_tiles(position, circuit) do
    Enum.reduce(
      neighbours(position, circuit),
      @shapes,
      fn {direction, _pos, neighbour}, shapes ->
        Enum.filter(shapes, &valid?(&1, neighbour, direction))
      end
    )
  end

  defp neighbours(position, circuit) do
    for direction <- [:above, :below, :left, :right] do
      pos = next(position, direction)
      {direction, pos, Map.get(circuit, pos, :obstruction)}
    end
  end

  defp connections(:obstruction), do: []
  defp connections(:vertical_trace), do: [:below, :above]
  defp connections(:horizontal_trace), do: [:right, :left]
  defp connections(:corner_below_right), do: [:below, :right]
  defp connections(:corner_below_left), do: [:below, :left]
  defp connections(:corner_above_right), do: [:above, :right]
  defp connections(:corner_above_left), do: [:above, :left]

  defp opposite(:below), do: :above
  defp opposite(:above), do: :below
  defp opposite(:left), do: :right
  defp opposite(:right), do: :left

  defp valid?(_shape, :damaged_trace, _direction), do: true

  defp valid?(shape, neighbour, direction) do
    direction in connections(shape) == opposite(direction) in connections(neighbour)
  end

  defp time_to_print(circuit) do
    tiles =
      for {pos, tile} <- circuit,
          tile not in [:obstruction, :damaged_trace],
          do: {pos, tile}

    Enum.sum_by(tiles, &time_to_print_tile/1)
  end

  defp time_to_print_tile({pos, tile}) do
    base_print_time(tile) * position_factor(pos)
  end

  defp base_print_time(:vertical_trace), do: 2
  defp base_print_time(:horizontal_trace), do: 3
  defp base_print_time(:corner_below_right), do: 5
  defp base_print_time(:corner_below_left), do: 7
  defp base_print_time(:corner_above_right), do: 11
  defp base_print_time(:corner_above_left), do: 13

  defp position_factor({row, col}), do: 1 + row + 1000 * col
end
