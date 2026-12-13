defmodule Day08.WordPass do
  @moduledoc """
  Advent of Code 2026, day 8: Word Pass.

  The parameters give a seed of letters, the 1-based position where the
  password starts and the password length. The seed is extended step by step:
  step N copies the N letters starting at the Nth one, in reverse order, to
  the end of the string.

  The letters of the password are found without building the string. Counting
  positions from 0, step N appends a block of N letters starting at
  `L + N(N - 1) / 2`, where L is the seed length, so a binary search finds the
  step that added a given position. Each letter of that block is a copy of an
  earlier one, found from its offset in the block; following the copies back
  always ends inside the seed.

  Part 1 reads the password at the given start. Part 2 reads it
  100000000000000 letters further on, far beyond any string that could be
  built.
  """

  @part2_start_offset 100_000_000_000_000

  @spec part1() :: String.t()
  @spec part1(String.t()) :: String.t()
  def part1(input \\ read_input()) do
    input
    |> parse()
    |> password(0)
  end

  @spec part2() :: String.t()
  @spec part2(String.t()) :: String.t()
  def part2(input \\ read_input()) do
    input
    |> parse()
    |> password(@part2_start_offset)
  end

  defp read_input do
    :aoc2026_elixir
    |> Application.app_dir("priv/day08/input.txt")
    |> File.read!()
  end

  defp parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&parse_line/1)
    |> Map.new()
  end

  defp parse_line("Seed: " <> seed), do: {:seed, seed}
  defp parse_line("Password start: " <> start), do: {:start, String.to_integer(start)}
  defp parse_line("Password length: " <> len), do: {:length, String.to_integer(len)}

  defp password(params, offset) do
    first = params.start + offset - 1

    first..(first + params.length - 1)
    |> Enum.map_join(&find_character(&1, params))
  end

  defp find_character(p, %{seed: seed}) when p < byte_size(seed), do: binary_part(seed, p, 1)

  defp find_character(p, %{seed: seed} = params) do
    seed_length = byte_size(seed)
    step = search_step_for_position(p, seed_length)
    k = p - start_of_step(step, seed_length)
    find_character(2 * step - 2 - k, params)
  end

  defp search_step_for_position(p, seed_length) do
    binary_search(1, p, p, seed_length)
  end

  defp binary_search(left, right, p, seed_length) do
    pivot = div(right + left, 2)

    cond do
      p < start_of_step(pivot, seed_length) -> binary_search(left, pivot, p, seed_length)
      p > end_of_step(pivot, seed_length) -> binary_search(pivot + 1, right, p, seed_length)
      true -> pivot
    end
  end

  defp start_of_step(n, seed_length), do: seed_length + div((n - 1) * n, 2)
  defp end_of_step(n, seed_length), do: seed_length + div(n * (n + 1), 2) - 1
end
