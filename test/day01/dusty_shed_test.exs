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

  @puzzle_input Application.app_dir(:aoc2026_elixir, "priv/day01/input.txt")

  # The puzzle input is not versioned, so a fresh clone cannot run this test.
  @tag skip: not File.exists?(@puzzle_input) && "puzzle input not available"
  test "puzzle input gives the accepted answers" do
    assert DustyShed.part1() == 289_762_200
    assert DustyShed.part2() == 67_156_852
  end
end
