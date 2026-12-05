defmodule Day01.DustyShed do
  @parts_count 3

  def part1(input \\ read_input()), do: product_of_ids_by_frequency(input, :desc)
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
