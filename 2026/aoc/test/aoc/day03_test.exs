defmodule AoC.Day03Test do
  use ExUnit.Case, async: true
  alias AoC.Day03

  test "find trees in a single line" do
    assert Day03.trees_in_line("#..#") == [0, 3]
    assert Day03.trees_in_line("....") == []
  end

  test "test one square examples" do
    assert Day03.part_1(AoC.Input.read_test(3, "example1")) == 1
    assert Day03.part_1(AoC.Input.read_test(3, "example2")) == 1
    assert Day03.part_1(AoC.Input.read_test(3, "example3")) == 1
    assert Day03.part_1(AoC.Input.read_test(3, "example4")) == 1
  end

  test "test two square examples" do
    assert Day03.part_1(AoC.Input.read_test(3, "example5")) == 2
    assert Day03.part_1(AoC.Input.read_test(3, "example6")) == 2
    assert Day03.part_1(AoC.Input.read_test(3, "example7")) == 2
  end

  test "test five square example" do
    assert Day03.part_1(AoC.Input.read_test(3, "example8")) == 5
  end

  test "test thirty square example" do
    assert Day03.part_1(AoC.Input.read_test(3, "example9")) == 30
  end

  test "test rotated squares" do
    assert Day03.part_2(AoC.Input.read_test(3, "example10")) == 1
    assert Day03.part_2(AoC.Input.read_test(3, "example11")) == 1
    assert Day03.part_2(AoC.Input.read_test(3, "example12")) == 6
    assert Day03.part_2(AoC.Input.read_test(3, "example13")) == 6
    assert Day03.part_2(AoC.Input.read_test(3, "example14")) == 5
    assert Day03.part_2(AoC.Input.read_test(3, "example15")) == 196
  end
end
