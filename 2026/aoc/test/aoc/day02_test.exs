defmodule AoC.Day02Test do
  use ExUnit.Case, async: true
  alias AoC.Day02

  test "distance function" do
    pattern = String.graphemes("roygbv")

    assert Day02.distance(pattern, "r", "o") == 1
    assert Day02.distance(pattern, "o", "b") == 3
    assert Day02.distance(pattern, "v", "v") == 6
    assert Day02.distance(pattern, "b", "g") == 5
  end

  test "part 1" do
    assert Day02.part_1("roygbv") == 11
    assert Day02.part_1("vbgyor") == 30
    assert Day02.part_1("vvvvvv") == 35
  end

  test "part 2" do
    assert Day02.part_2("rybryb") == 32
    assert Day02.part_2("vrvbvg") == 33
    assert Day02.part_2("groovyyoyo") == 55
    assert Day02.part_2("roygbvroygbvroygbv") == 103
  end
end
