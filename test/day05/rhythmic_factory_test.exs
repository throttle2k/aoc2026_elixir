defmodule Day05.RhythmicFactoryTest do
  use ExUnit.Case, async: true
  alias Day05.RhythmicFactory

  test "part 1 - every value reachable with the example buttons" do
    assert RhythmicFactory.part1("[9] [*9] [/2] [1->9] [oct] [bksp]\n") == 4268
  end

  test "part 1 - appending replaces the initial zero and fewer presses count too" do
    assert RhythmicFactory.part1("[3]\n") == 369
  end

  test "part 1 - multiplying keeps zero at zero" do
    assert RhythmicFactory.part1("[3] [*11]\n") == 732
  end

  test "part 1 - dividing rounds down" do
    assert RhythmicFactory.part1("[9] [/7]\n") == 1141
  end

  test "part 1 - replacing changes every matching digit" do
    assert RhythmicFactory.part1("[1] [1->8]\n") == 300
  end

  test "part 1 - replacing the zero digit works on the initial screen" do
    assert RhythmicFactory.part1("[0->8]\n") == 8
  end

  test "part 1 - octal rewrites the value with its base 8 digits" do
    assert RhythmicFactory.part1("[8] [oct]\n") == 1244
  end

  test "part 1 - backspace on a single digit leaves zero" do
    assert RhythmicFactory.part1("[2] [bksp]\n") == 246
  end

  test "part 2 - every value reachable with the example buttons" do
    assert RhythmicFactory.part2("[9] [*9] [/2] [1->9] [oct] [bksp]\n") == 35_332_647
  end

  test "part 2 - appending stops at four digits" do
    assert RhythmicFactory.part2("[3]\n") == 3702
  end

  test "part 2 - multiplying beyond four digits does nothing" do
    assert RhythmicFactory.part2("[2] [*2]\n") == 422_270
  end

  test "part 2 - octal beyond four digits does nothing" do
    assert RhythmicFactory.part2("[7] [oct]\n") == 75_019
  end

  @tag skip: PuzzleAnswers.skip_reason(5, 1)
  test "part 1 - puzzle input gives the accepted answer" do
    assert to_string(RhythmicFactory.part1()) == PuzzleAnswers.fetch!(5, 1)
  end

  @tag skip: PuzzleAnswers.skip_reason(5, 2)
  test "part 2 - puzzle input gives the accepted answer" do
    assert to_string(RhythmicFactory.part2()) == PuzzleAnswers.fetch!(5, 2)
  end
end
