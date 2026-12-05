defmodule Day02.FulminatingFarmland do
  @moduledoc """
  Advent of Code 2026, day 2: Fulminating Farmland.

  A robot moves along waypoints that repeat the colors red, orange, yellow,
  green, blue and violet, starting at a red one. Each instruction of its
  program names a color, and the robot travels to the very next waypoint of
  that color: one step away at least, six when the color is the current one.

  Part 1 returns the total distance travelled following the program as given.
  Part 2 rearranges the program so that every instruction moves the robot as
  far as possible, and returns the resulting total distance.
  """

  @char_to_color %{
    "r" => :red,
    "o" => :orange,
    "y" => :yellow,
    "g" => :green,
    "b" => :blue,
    "v" => :violet
  }
  @start :red

  @spec part1() :: non_neg_integer()
  @spec part1(String.t()) :: non_neg_integer()
  def part1(input \\ read_input()) do
    input
    |> parse_program()
    |> travel_in_order()
  end

  @spec part2() :: non_neg_integer()
  @spec part2(String.t()) :: non_neg_integer()
  def part2(input \\ read_input()) do
    input
    |> parse_program()
    |> Enum.frequencies()
    |> travel_farthest_first(@start, 0)
  end

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day02/input.txt")
    |> File.read!()
  end

  defp parse_program(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&parse_color/1)
  end

  defp parse_color(char) do
    case Map.fetch(@char_to_color, char) do
      {:ok, color} -> color
      :error -> raise ArgumentError, "unknown color #{inspect(char)}"
    end
  end

  defp travel_in_order(program) do
    [@start | program]
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.sum_by(fn [from, to] -> steps(from, to) end)
  end

  defp travel_farthest_first(remaining, _waypoint, distance) when map_size(remaining) == 0,
    do: distance

  defp travel_farthest_first(remaining, waypoint, distance) do
    target =
      remaining
      |> Map.keys()
      |> Enum.max_by(&steps(waypoint, &1))

    travel_farthest_first(
      take_one(remaining, target),
      target,
      distance + steps(waypoint, target)
    )
  end

  defp take_one(remaining, color) do
    case remaining do
      %{^color => 1} -> Map.delete(remaining, color)
      %{^color => count} -> %{remaining | color => count - 1}
    end
  end

  # At least one step is always taken, so reaching the same color costs a full loop.
  defp steps(from, to), do: count_steps(next(from), to, 1)

  defp count_steps(to, to, count), do: count
  defp count_steps(current, to, count), do: count_steps(next(current), to, count + 1)

  defp next(:red), do: :orange
  defp next(:orange), do: :yellow
  defp next(:yellow), do: :green
  defp next(:green), do: :blue
  defp next(:blue), do: :violet
  defp next(:violet), do: :red
end
