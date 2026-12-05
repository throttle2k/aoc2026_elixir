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
end
