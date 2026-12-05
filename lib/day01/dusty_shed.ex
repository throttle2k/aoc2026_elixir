defmodule Day01.DustyShed do
  @moduledoc """
  Advent of Code 2026, day 1: Dusty Shed.

  The input lists the ID number of every container in the shed, one per line.
  Part 1 multiplies together the three IDs that appear most often in the list,
  part 2 the three IDs that appear least often.
  """

  @parts_count 3

  @spec part1() :: integer()
  @spec part1(String.t()) :: integer()
  def part1(input \\ read_input()), do: product_of_ids_by_frequency(input, :desc)

  @spec part2() :: integer()
  @spec part2(String.t()) :: integer()
  def part2(input \\ read_input()), do: product_of_ids_by_frequency(input, :asc)

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day01/input.txt")
    |> File.read!()
  end

  defp product_of_ids_by_frequency(input, order) do
    input
    |> String.split()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_id, count} -> count end, order)
    |> Enum.take(@parts_count)
    |> Enum.map(fn {id, _count} -> id end)
    |> Enum.product()
  end
end
