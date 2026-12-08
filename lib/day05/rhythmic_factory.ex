defmodule Day05.RhythmicFactory do
  @moduledoc """
  Advent of Code 2026, day 5: Rhythmic Factory.

  The input lists the buttons of a fancy microwave whose screen starts at 0.
  Each button changes the displayed value: `[A]` appends `A` (replacing a lone
  0), `[*A]` multiplies by `A`, `[/A]` divides by `A` rounding down, `[A->B]`
  replaces every `A` among the digits with `B`, `[oct]` rewrites the value with
  the digits of its octal representation and `[bksp]` drops the last digit.
  Part 1 sums every distinct value reachable with at most three button presses.
  Part 2 drops the limit on presses, but the screen shows at most four digits
  and a button that would exceed them leaves the value unchanged: it sums every
  distinct value reachable with any number of presses.
  """

  @max_presses 3
  @display_limit 9_999

  @spec part1() :: non_neg_integer()
  @spec part1(String.t()) :: non_neg_integer()
  def part1(input \\ read_input()) do
    input
    |> parse_buttons()
    |> reachable_values(@max_presses, :infinity)
    |> Enum.sum()
  end

  @spec part2() :: non_neg_integer()
  @spec part2(String.t()) :: non_neg_integer()
  def part2(input \\ read_input()) do
    input
    |> parse_buttons()
    |> reachable_values(:infinity, @display_limit)
    |> Enum.sum()
  end

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day05/input.txt")
    |> File.read!()
  end

  defp parse_buttons(input) do
    input
    |> String.split()
    |> Enum.map(&parse/1)
  end

  defp parse("[bksp]"), do: :backspace
  defp parse("[oct]"), do: :octal

  defp parse("[" <> rest) do
    inner = String.trim_trailing(rest, "]")
    parse_inner(inner)
  end

  defp parse_inner("/" <> n), do: {:div, String.to_integer(n)}
  defp parse_inner("*" <> n), do: {:mul, String.to_integer(n)}

  defp parse_inner(command) do
    case String.split(command, "->") do
      [from, to] -> {:replace, from, to}
      [n] -> {:append, String.to_integer(n)}
    end
  end

  defp press(value, :backspace), do: div(value, 10)

  defp press(value, :octal), do: value |> Integer.to_string(8) |> String.to_integer()
  defp press(value, {:div, n}), do: div(value, n)
  defp press(value, {:mul, n}), do: value * n
  defp press(0, {:append, n}), do: n
  defp press(value, {:append, n}), do: value * 10 + n

  defp press(value, {:replace, from, to}) do
    value
    |> Integer.to_string()
    |> String.replace(from, to)
    |> String.to_integer()
  end

  defp reachable_values(instructions, max_presses, display_limit) do
    Stream.iterate(1, &(&1 + 1))
    |> Enum.reduce_while({MapSet.new([0]), MapSet.new([0])}, fn count, {seen, frontier} ->
      reached =
        for value <- frontier,
            instruction <- instructions,
            pressed = press(value, instruction),
            display_limit == :infinity or pressed <= display_limit,
            into: MapSet.new(),
            do: pressed

      new_seen = MapSet.union(seen, reached)
      new_frontier = MapSet.difference(reached, seen)

      if done?(count, max_presses, new_frontier) do
        {:halt, new_seen}
      else
        {:cont, {new_seen, new_frontier}}
      end
    end)
  end

  defp done?(_count, :infinity, frontier), do: Enum.empty?(frontier)
  defp done?(count, max_presses, _frontier), do: count == max_presses
end
