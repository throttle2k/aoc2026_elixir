defmodule Day03.FoggyForest do
  @moduledoc """
  Advent of Code 2026, day 3: Foggy Forest.

  The input is a map of the forest, where `#` marks a tree and `.` bare ground.
  Part 1 counts the grid-aligned squares, of any size, whose four corners are
  all trees. Part 2 counts the squares at any rotation as well.
  """

  @spec part1() :: non_neg_integer()
  @spec part1(String.t()) :: non_neg_integer()
  def part1(input \\ read_input()) do
    input
    |> parse_forest()
    |> count_all_squares()
  end

  @spec part2() :: non_neg_integer()
  @spec part2(String.t()) :: non_neg_integer()
  def part2(input \\ read_input()) do
    input
    |> parse_forest()
    |> count_all_rotated_squares()
  end

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day03/input.txt")
    |> File.read!()
  end

  defp parse_forest(input) do
    lines = String.split(input)

    %{
      trees: parse_trees(lines),
      rows: length(lines),
      cols: lines |> hd() |> String.length()
    }
  end

  defp parse_trees(lines) do
    for {line, row} <- Enum.with_index(lines),
        {"#", col} <- line |> String.graphemes() |> Enum.with_index(),
        into: MapSet.new(),
        do: {row, col}
  end

  defp count_all_squares(%{trees: trees} = forest) do
    trees
    |> Enum.flat_map(&squares_from_corner(&1, forest))
    |> Enum.count(&all_trees?(&1, trees))
  end

  defp squares_from_corner({row, col}, %{rows: rows, cols: cols}) do
    max_side = min(rows - 1 - row, cols - 1 - col)

    for side <- 1..max_side//1 do
      [{row + side, col}, {row, col + side}, {row + side, col + side}]
    end
  end

  defp count_all_rotated_squares(%{trees: trees}) do
    trees
    |> pairs()
    |> Stream.flat_map(&squares_from_two_corners/1)
    |> Enum.count(&all_trees?(&1, trees))
    # Every square is found once from each of its four sides.
    |> div(4)
  end

  defp pairs(trees) do
    trees
    |> MapSet.to_list()
    |> Stream.unfold(fn
      [] -> nil
      [first | rest] -> {Enum.map(rest, &{first, &1}), rest}
    end)
    |> Stream.concat()
  end

  defp squares_from_two_corners({{r1, c1} = a, {r2, c2} = b}) do
    for perpendicular <- perpendiculars({r2 - r1, c2 - c1}) do
      [move(b, perpendicular), move(a, perpendicular)]
    end
  end

  # A quarter turn of a grid offset swaps its components and negates one of them,
  # so the other two corners always land on grid points.
  defp perpendiculars({dr, dc}), do: [{dc, -dr}, {-dc, dr}]

  defp move({row, col}, {dr, dc}), do: {row + dr, col + dc}

  defp all_trees?(corners, trees) do
    Enum.all?(corners, &MapSet.member?(trees, &1))
  end
end
