defmodule AoC.Day01Test do
  use ExUnit.Case, async: true
  alias AoC.Day01

  test "part1" do
    assert Day01.part_1(AoC.Input.read_test(1, "part1")) == 186_276
  end

  test "part2" do
    assert Day01.part_2(AoC.Input.read_test(1, "part1")) == 193_050
  end
end
