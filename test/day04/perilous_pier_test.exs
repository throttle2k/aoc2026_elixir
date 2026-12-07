defmodule Day04.PerilousPierTest do
  use ExUnit.Case, async: true
  alias Day04.PerilousPier

  test "part 1 - fully readable barcode repeating its instructions" do
    assert PerilousPier.part1("rgbrgbrgbr\n") == 3
  end

  test "part 1 - illegible color chosen to shorten the instructions" do
    assert PerilousPier.part1("?rv\n") == 2
  end

  test "part 1 - few known colors still need many instructions" do
    assert PerilousPier.part1("o??v???y\n") == 5
  end

  test "part 1 - known colors spread over a period of four" do
    assert PerilousPier.part1("??bg?v??\n") == 4
  end

  test "part 1 - single known color needs one instruction" do
    assert PerilousPier.part1("??b?????\n") == 1
  end

  test "part 1 - fully illegible barcode needs one instruction" do
    assert PerilousPier.part1("???\n") == 1
  end

  test "part 1 - repetition may be cut off before completing" do
    assert PerilousPier.part1("rgr\n") == 2
  end

  test "part 1 - barcode without repetition needs its full length" do
    assert PerilousPier.part1("rrrrg\n") == 5
  end

  test "part 1 - total instructions for the whole list" do
    barcodes = """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """

    assert PerilousPier.part1(barcodes) == 16
  end

  test "part 2 - lines are joined into one long barcode" do
    document = """
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """

    assert PerilousPier.part2(document) == 16
  end

  test "part 2 - repetition continues across line breaks" do
    document = """
    rg
    b
    rg
    """

    assert PerilousPier.part2(document) == 3
  end

  test "part 2 - part 1 example read as a single barcode" do
    document = """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """

    assert PerilousPier.part2(document) == 29
  end

  @tag skip: PuzzleAnswers.skip_reason(4, 1)
  test "part 1 - puzzle input gives the accepted answer" do
    assert to_string(PerilousPier.part1()) == PuzzleAnswers.fetch!(4, 1)
  end

  @tag skip: PuzzleAnswers.skip_reason(4, 2)
  test "part 2 - puzzle input gives the accepted answer" do
    assert to_string(PerilousPier.part2()) == PuzzleAnswers.fetch!(4, 2)
  end
end
