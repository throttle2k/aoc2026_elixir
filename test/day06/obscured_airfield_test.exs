defmodule Day06.ObscuredAirfieldTest do
  use ExUnit.Case, async: true
  alias Day06.ObscuredAirfield

  # 4 9 2
  # 1 6 5
  # 3 8 7
  @example_manual """
  7-8
  6-9,8
  1-4,6
  5-7,6,2
  9-2,4
  3-1
  8-3
  """

  # 27 82 18
  # 42 25 73
  # 67 70 93
  @multi_digit_manual """
  25-42,73,70
  70-67,93
  18-82
  27-42
  93-73
  42-67
  82-27,25
  73-18
  """

  # 431 254 504 766 149
  # 174 940 648 196 474
  # 696 159 619 319 138
  # 188 544 528 171 346
  # 192 664 534 160 946
  @five_by_five_manual """
  619-159,648
  528-171,619
  171-319,160
  766-149,196
  160-534,946
  431-254,174
  474-196
  648-504
  138-474
  149-474
  696-159,174,188
  319-619,138,196
  192-664,188
  544-528,159,664
  196-648
  946-346
  504-766
  254-504,940
  346-171,138
  534-664,528
  940-174,648,159
  188-544
  """

  test "part 1 - middle light of the example grid" do
    assert ObscuredAirfield.part1(@example_manual) == 6
  end

  test "part 1 - lights with multi-digit IDs" do
    assert ObscuredAirfield.part1(@multi_digit_manual) == 25
  end

  test "part 1 - middle light among nine lights with four wires" do
    assert ObscuredAirfield.part1(@five_by_five_manual) == 619
  end

  test "part 2 - example grid placed by lights 1, 2 and 3" do
    placements = %{1 => {11, 20}, 2 => {10, 22}, 3 => {12, 20}}

    assert ObscuredAirfield.part2(@example_manual, placements, 7) == "12,22"
  end

  test "part 2 - grid rotated by a quarter turn" do
    placements = %{431 => {30, 10}, 528 => {27, 12}, 160 => {26, 13}}

    assert ObscuredAirfield.part2(@five_by_five_manual, placements, 766) == "30,13"
  end

  test "part 2 - grid flipped over" do
    placements = %{174 => {6, 40}, 619 => {7, 42}, 946 => {9, 44}}

    assert ObscuredAirfield.part2(@five_by_five_manual, placements, 192) == "9,40"
  end

  @tag skip: PuzzleAnswers.skip_reason(6, 1)
  test "part 1 - puzzle input gives the accepted answer" do
    assert to_string(ObscuredAirfield.part1()) == PuzzleAnswers.fetch!(6, 1)
  end

  @tag skip: PuzzleAnswers.skip_reason(6, 2)
  test "part 2 - puzzle input gives the accepted answer" do
    assert ObscuredAirfield.part2() == PuzzleAnswers.fetch!(6, 2)
  end
end
