defmodule AoC.Day01Test do
  use ExUnit.Case, async: true

  test "loads the sample input fixture" do
    assert AoC.Input.read(1, :test) == "sample input\n"
  end

  # Separate part-specific examples can use:
  # AoC.Input.read_test(1, "part1")
  # AoC.Input.read_test(1, "part2")
end
