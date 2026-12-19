defmodule Day09.PeacefulParlorTest do
  use ExUnit.Case, async: true
  alias Day09.PeacefulParlor

  @first_example """
  ...#..
  ......
  F...F.
  L..7..
  ......
  ...#..
  """

  @larger_example """
  ..........
  .|.F..|...
  ..|....-..
  ...L.F-..J
  L...#...-.
  .....-...|
  ..7#L..|..
  |.........
  ..||..-.-.
  ..........
  """

  test "part 1 - print time of the first example" do
    assert PeacefulParlor.part1(@first_example) == 290_521
  end

  test "part 1 - print time of an undamaged board" do
    board = """
    F-7
    |#|
    L-J
    """

    assert PeacefulParlor.part1(board) == 50_104
  end

  test "part 1 - print time of the larger example" do
    assert PeacefulParlor.part1(@larger_example) == 1_853_455
  end

  test "part 1 - a fully damaged 2x2 board becomes a closed loop" do
    board = """
    ..
    ..
    """

    assert PeacefulParlor.part1(board) == 20_060
  end

  test "part 1 - only the corners of a fully damaged 4x4 board are deduced" do
    board = """
    ....
    ....
    ....
    ....
    """

    assert PeacefulParlor.part1(board) == 60_108
  end

  test "part 1 - obstructions take no time to print" do
    board = """
    ###
    ###
    """

    assert PeacefulParlor.part1(board) == 0
  end

  @tag skip: PuzzleAnswers.skip_reason(9, 1)
  test "part 1 - puzzle input gives the accepted answer" do
    assert to_string(PeacefulParlor.part1()) == PuzzleAnswers.fetch!(9, 1)
  end

  test "part 2 - print time of the first example" do
    assert PeacefulParlor.part2(@first_example) == 662_985
  end

  test "part 2 - print time of the larger example" do
    assert PeacefulParlor.part2(@larger_example) == 2_663_193
  end

  test "part 2 - an undamaged loop is left as it is" do
    board = """
    F-7
    |#|
    L-J
    """

    assert PeacefulParlor.part2(board) == 50_104
  end

  # Two 2x2 loops side by side would fit every neighbour, but they are not a
  # single circuit: only the outer loop is.
  test "part 2 - two separate loops are not a valid repair" do
    board = """
    ....
    ....
    """

    assert PeacefulParlor.part2(board) == 78_078
  end

  @tag skip: PuzzleAnswers.skip_reason(9, 2)
  test "part 2 - puzzle input gives the accepted answer" do
    assert to_string(PeacefulParlor.part2()) == PuzzleAnswers.fetch!(9, 2)
  end
end
