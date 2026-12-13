defmodule Day08.WordPassTest do
  use ExUnit.Case, async: true
  alias Day08.WordPass

  defp parameters(seed, start, length) do
    """
    Seed: #{seed}
    Password start: #{start}
    Password length: #{length}
    """
  end

  test "part 1 - password of the example parameters" do
    assert WordPass.part1(parameters("abcde", 60, 8)) == "dceacbed"
  end

  test "part 1 - password already contained in the seed" do
    assert WordPass.part1(parameters("abcde", 2, 3)) == "bcd"
  end

  # After step 10 the example string is exactly 60 letters long.
  test "part 1 - password ending on the last letter of a step" do
    assert WordPass.part1(parameters("abcde", 53, 8)) == "bedeaccd"
  end

  test "part 1 - password needing one letter more than a step gives" do
    assert WordPass.part1(parameters("abcde", 54, 8)) == "edeaccdc"
  end

  test "part 1 - password ending on the last letter of the string" do
    assert WordPass.part1(parameters("abcde", 64, 8)) == "cbedeacc"
  end

  # The string reaches 1039 letters after 45 steps.
  test "part 1 - password far from a short seed" do
    assert WordPass.part1(parameters("wxyz", 1000, 12)) == "xyywzzwxywxy"
  end

  @tag skip: PuzzleAnswers.skip_reason(8, 1)
  test "part 1 - puzzle input gives the accepted answer" do
    assert WordPass.part1() == PuzzleAnswers.fetch!(8, 1)
  end

  test "part 2 - password of the example parameters" do
    assert WordPass.part2(parameters("abcde", 60, 8)) == "edebcaac"
  end

  # Step 14142136 of the example ends on letter 100000012392321: these eight
  # letters are the last four of that step and the first four of the next.
  test "part 2 - password across two steps" do
    assert WordPass.part2(parameters("abcde", 12_392_318, 8)) == "cdebbcca"
  end

  test "part 2 - password ending on the last letter of a step" do
    assert WordPass.part2(parameters("abcde", 12_392_314, 8)) == "bcaecdeb"
  end

  test "part 2 - password from a different seed" do
    assert WordPass.part2(parameters("wxyz", 1000, 12)) == "xwxywyxyzwxz"
  end

  @tag skip: PuzzleAnswers.skip_reason(8, 2)
  test "part 2 - puzzle input gives the accepted answer" do
    assert WordPass.part2() == PuzzleAnswers.fetch!(8, 2)
  end
end
