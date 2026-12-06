defmodule PuzzleAnswers do
  @moduledoc """
  Accepted answers for the author's own puzzle inputs.

  Advent of Code asks not to publish puzzle inputs, and these answers are only
  meaningful together with them, so both live outside version control in
  `priv/dayNN/`: `input.txt` and `answers.txt`, the latter holding one answer
  per line, part 1 first.
  """

  @doc """
  Returns why the regression test for the given part cannot run, or `false`
  when both the puzzle input and its answer are available. Meant for
  `@tag skip: ...`.
  """
  @spec skip_reason(pos_integer(), pos_integer()) :: false | String.t()
  def skip_reason(day, part) do
    cond do
      not File.exists?(path(day, "input.txt")) -> "puzzle input not available"
      answer(day, part) == :error -> "answer for part #{part} not available"
      true -> false
    end
  end

  @doc """
  Returns the accepted answer for the given part, as written in `answers.txt`.
  """
  @spec fetch!(pos_integer(), pos_integer()) :: String.t()
  def fetch!(day, part) do
    case answer(day, part) do
      {:ok, answer} -> answer
      :error -> raise ArgumentError, "no answer recorded for day #{day}, part #{part}"
    end
  end

  defp answer(day, part) do
    with {:ok, content} <- File.read(path(day, "answers.txt")),
         answer when is_binary(answer) <- content |> String.split() |> Enum.at(part - 1) do
      {:ok, answer}
    else
      _ -> :error
    end
  end

  defp path(day, file_name) do
    day_dir = "day" <> String.pad_leading(Integer.to_string(day), 2, "0")
    Application.app_dir(:aoc2026_elixir, Path.join(["priv", day_dir, file_name]))
  end
end
