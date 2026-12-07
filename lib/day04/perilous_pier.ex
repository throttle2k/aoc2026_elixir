defmodule Day04.PerilousPier do
  @moduledoc """
  Advent of Code 2026, day 4: Perilous Pier.

  The input lists damaged barcodes made of six colors (`r`, `o`, `y`, `g`, `b`,
  `v`), where `?` marks a color that can no longer be read. The barcode printer
  repeats a sequence of instructions, one color each, until it reaches the
  barcode's length, and any color may be printed where the barcode has a `?`.
  Part 1 sums, over every barcode in the list, the length of the shortest
  instruction sequence that reprints it. Part 2 joins all the lines into one
  long barcode and finds the shortest instruction sequence for it.
  """

  @spec part1() :: pos_integer()
  @spec part1(String.t()) :: pos_integer()
  def part1(input \\ read_input()) do
    input
    |> String.split()
    |> Enum.map(&parse_colors/1)
    |> Enum.map(&min_valid_length/1)
    |> Enum.sum()
  end

  @spec part2() :: pos_integer()
  @spec part2(String.t()) :: pos_integer()
  def part2(input \\ read_input()) do
    input
    |> String.split()
    |> Enum.join()
    |> parse_colors()
    |> min_valid_length()
  end

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day04/input.txt")
    |> File.read!()
  end

  defp parse_color("r"), do: :red
  defp parse_color("o"), do: :orange
  defp parse_color("y"), do: :yellow
  defp parse_color("g"), do: :green
  defp parse_color("b"), do: :blue
  defp parse_color("v"), do: :violet
  defp parse_color("?"), do: :unknown

  defp parse_colors(line) do
    line
    |> String.graphemes()
    |> Enum.map(&parse_color/1)
  end

  defp min_valid_length(barcode) do
    barcode
    |> Enum.with_index()
    |> Enum.filter(fn {color, _pos} -> color != :unknown end)
    |> try_length(1)
  end

  defp try_length(known_colors, size) do
    case known_colors
         |> Enum.reduce_while(%{}, fn {color, pos}, color_map ->
           sequence_pos = rem(pos, size)

           case Map.fetch(color_map, sequence_pos) do
             {:ok, ^color} -> {:cont, color_map}
             {:ok, _color} -> {:halt, :conflict}
             :error -> {:cont, Map.put(color_map, sequence_pos, color)}
           end
         end) do
      :conflict -> try_length(known_colors, size + 1)
      _ -> size
    end
  end
end
