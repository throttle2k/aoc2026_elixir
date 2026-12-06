defmodule Day01.DustyShedTest do
  use ExUnit.Case, async: true
  alias Day01.DustyShed

  @test_input """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  test "part 1 - most common product" do
    assert DustyShed.part1(@test_input) == 186_276
  end

  test "part 2 - least common product" do
    assert DustyShed.part2(@test_input) == 193_050
  end

  @tag skip: PuzzleAnswers.skip_reason(1, 1)
  test "part 1 - puzzle input gives the accepted answer" do
    assert to_string(DustyShed.part1()) == PuzzleAnswers.fetch!(1, 1)
  end

  @tag skip: PuzzleAnswers.skip_reason(1, 2)
  test "part 2 - puzzle input gives the accepted answer" do
    assert to_string(DustyShed.part2()) == PuzzleAnswers.fetch!(1, 2)
  end
end
