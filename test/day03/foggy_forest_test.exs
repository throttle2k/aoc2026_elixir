defmodule Day03.FoggyForestTest do
  use ExUnit.Case, async: true
  alias Day03.FoggyForest

  test "part 1 - one square on the outer corners" do
    map = """
    #...#
    .....
    .....
    .....
    #...#
    """

    assert FoggyForest.part1(map) == 1
  end

  test "part 1 - one square away from the map corners" do
    map = """
    .#..#
    .....
    .....
    .#..#
    .....
    """

    assert FoggyForest.part1(map) == 1
  end

  test "part 1 - one square of side one" do
    map = """
    .....
    .....
    .##..
    .##..
    .....
    """

    assert FoggyForest.part1(map) == 1
  end

  test "part 1 - one square among many trees" do
    map = """
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """

    assert FoggyForest.part1(map) == 1
  end

  test "part 1 - two nested squares" do
    map = """
    #..#
    .##.
    .##.
    #..#
    """

    assert FoggyForest.part1(map) == 2
  end

  test "part 1 - two squares sharing a corner" do
    map = """
    #...#
    .....
    ..#.#
    .....
    #.#.#
    """

    assert FoggyForest.part1(map) == 2
  end

  test "part 1 - two overlapping squares" do
    map = """
    #...#..
    .......
    ..#...#
    .......
    #...#..
    .......
    ..#...#
    """

    assert FoggyForest.part1(map) == 2
  end

  test "part 1 - two separate squares among other trees" do
    map = """
    .##..
    .##.#
    .....
    #.##.
    ..##.
    """

    assert FoggyForest.part1(map) == 2
  end

  test "part 1 - four small squares and one large" do
    map = """
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    """

    assert FoggyForest.part1(map) == 5
  end

  test "part 1 - every square of a map full of trees" do
    map = """
    #####
    #####
    #####
    #####
    #####
    """

    assert FoggyForest.part1(map) == 30
  end

  test "part 1 - rectangles that are not squares do not count" do
    map = """
    #..#
    #..#
    """

    assert FoggyForest.part1(map) == 0
  end

  test "part 2 - one grid-aligned square" do
    map = """
    #...#
    .....
    .....
    .....
    #...#
    """

    assert FoggyForest.part2(map) == 1
  end

  test "part 2 - one slightly rotated square" do
    map = """
    .#...
    ....#
    .....
    #....
    ...#.
    """

    assert FoggyForest.part2(map) == 1
  end

  test "part 2 - one square rotated by 45 degrees" do
    map = """
    ..#..
    .....
    #...#
    .....
    ..#..
    """

    assert FoggyForest.part2(map) == 1
  end

  test "part 2 - one large rotated square" do
    map = """
    ....#..
    .......
    #......
    .......
    ......#
    .......
    ..#....
    """

    assert FoggyForest.part2(map) == 1
  end

  test "part 2 - grid-aligned squares of three sizes" do
    map = """
    #..#..#
    .......
    .......
    #..#..#
    .......
    .......
    #..#..#
    """

    assert FoggyForest.part2(map) == 6
  end

  test "part 2 - rotated squares of three sizes" do
    map = """
    ..#....
    ....#..
    .#....#
    ...#...
    #....#.
    ..#....
    ....#..
    """

    assert FoggyForest.part2(map) == 6
  end

  test "part 2 - rotated squares among many trees" do
    map = """
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """

    assert FoggyForest.part2(map) == 5
  end

  test "part 2 - every square of a map full of trees" do
    map = """
    #######
    #######
    #######
    #######
    #######
    #######
    #######
    """

    assert FoggyForest.part2(map) == 196
  end

  test "part 2 - rhombuses that are not squares do not count" do
    map = """
    ..#..
    #...#
    ..#..
    """

    assert FoggyForest.part2(map) == 0
  end

  test "part 2 - rotated rectangles that are not squares do not count" do
    map = """
    .#..
    #...
    ...#
    ..#.
    """

    assert FoggyForest.part2(map) == 0
  end

  @tag skip: PuzzleAnswers.skip_reason(3, 1)
  test "part 1 - puzzle input gives the accepted answer" do
    assert to_string(FoggyForest.part1()) == PuzzleAnswers.fetch!(3, 1)
  end

  @tag skip: PuzzleAnswers.skip_reason(3, 2)
  test "part 2 - puzzle input gives the accepted answer" do
    assert to_string(FoggyForest.part2()) == PuzzleAnswers.fetch!(3, 2)
  end
end
