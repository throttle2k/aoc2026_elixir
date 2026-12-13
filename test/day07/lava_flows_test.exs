defmodule Day07.LavaFlowsTest do
  use ExUnit.Case, async: true
  alias Day07.LavaFlows

  @example_instructions """
  A is at 10606,13707
  B is +17,-161 from A
  C is -91,+60 from D
  E is at 10379,13888
  G is +0,-0 from H
  SHOVEL is between F and C
  F is at 9960,13817
  D is between E and B
  """

  # CAMP is defined twice, once through TENT, which depends on the
  # undefined RIVER; SHOVELS only shares a prefix with SHOVEL.
  @unrelated_duplicates_instructions """
  SHOVELS is at 1,1
  CAMP is between NORTH and TENT
  SHOVEL is between NORTH and SOUTH
  TENT is +3,+3 from RIVER
  NORTH is at 100,200
  CAMP is at 5,5
  SOUTH is -40,+60 from NORTH
  """

  # CRATER is reached both directly and through VENT.
  @shared_location_instructions """
  VENT is +0,-300 from CRATER
  SHOVEL is between VENT and CRATER
  CRATER is between PEAK and RIDGE
  RIDGE is -120,+0 from PEAK
  PEAK is at 500,800
  """

  test "part 1 - shovel of the example instructions" do
    assert LavaFlows.part1(@example_instructions) == "10185,13797"
  end

  test "part 1 - unrelated locations defined twice or left unresolvable" do
    assert LavaFlows.part1(@unrelated_duplicates_instructions) == "80,230"
  end

  test "part 1 - location reached along two paths" do
    assert LavaFlows.part1(@shared_location_instructions) == "440,650"
  end

  @tag skip: PuzzleAnswers.skip_reason(7, 1)
  test "part 1 - puzzle input gives the accepted answer" do
    assert LavaFlows.part1() == PuzzleAnswers.fetch!(7, 1)
  end

  # X is never placed: it is only the origin of GATE's offset. TOWER and HILL
  # cannot be located at all.
  @offset_origin_instructions """
  TOWER is -3,+3 from HILL
  GATE is +15,-40 from X
  GATE is at 120,340
  """

  # X is one end of a midpoint whose other end is found from ROCK.
  @midpoint_end_instructions """
  CAMP is between X and BASE
  ROCK is at 20,30
  CAMP is at 50,60
  BASE is +10,+0 from ROCK
  """

  # No instruction can be resolved on its own: ASH, BASALT, EMBER, KILN and X
  # are only found by combining the instructions.
  @combined_instructions """
  CINDER is between ASH and BASALT
  KILN is between ASH and X
  EMBER is +6,-2 from ASH
  GEYSER is at 2,56
  KILN is -4,+5 from BASALT
  EMBER is between BASALT and GEYSER
  CINDER is at 20,30
  """

  test "part 2 - X as the origin of a known location's offset" do
    assert LavaFlows.part2(@offset_origin_instructions) == "105,380"
  end

  test "part 2 - X as one end of a known midpoint" do
    assert LavaFlows.part2(@midpoint_end_instructions) == "70,90"
  end

  test "part 2 - X found only by combining instructions" do
    assert LavaFlows.part2(@combined_instructions) == "42,10"
  end

  @tag skip: PuzzleAnswers.skip_reason(7, 2)
  test "part 2 - puzzle input gives the accepted answer" do
    assert LavaFlows.part2() == PuzzleAnswers.fetch!(7, 2)
  end
end
