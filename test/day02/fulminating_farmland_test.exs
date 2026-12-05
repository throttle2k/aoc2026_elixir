defmodule Day02.FulminatingFarmlandTest do
  use ExUnit.Case, async: true
  alias Day02.FulminatingFarmland

  test "part 1 - distance for program obbvb" do
    assert FulminatingFarmland.part1("obbvb") == 16
  end

  test "part 1 - distance for program roygbv" do
    assert FulminatingFarmland.part1("roygbv") == 11
  end

  test "part 1 - distance for program vbgyor" do
    assert FulminatingFarmland.part1("vbgyor") == 30
  end

  test "part 1 - distance for program vvvvvv" do
    assert FulminatingFarmland.part1("vvvvvv") == 35
  end

  test "part 2 - distance for program rybryb with reordering" do
    assert FulminatingFarmland.part2("rybryb") == 32
  end

  test "part 2 - distance for program vrvbvg with reordering" do
    assert FulminatingFarmland.part2("vrvbvg") == 33
  end

  test "part 2 - distance for program groovyyoyo with reordering" do
    assert FulminatingFarmland.part2("groovyyoyo") == 55
  end

  test "part 2 - distance for program roygbvroygbvroygbv with reordering" do
    assert FulminatingFarmland.part2("roygbvroygbvroygbv") == 103
  end

  @puzzle_input Application.app_dir(:aoc2026_elixir, "priv/day02/input.txt")

  # The puzzle input is not versioned, so a fresh clone cannot run this test.
  @tag skip: not File.exists?(@puzzle_input) && "puzzle input not available"
  test "puzzle input gives the accepted answers" do
    assert FulminatingFarmland.part1() == 3475
    assert FulminatingFarmland.part2() == 5677
  end
end
