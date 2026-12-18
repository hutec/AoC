defmodule AoC.Day04Test do
  use ExUnit.Case, async: true
  alias AoC.Day04

  test "expanding barcode to regex" do
    assert "rrv" =~ Day04.to_regex("?rv")
    refute "xrv" =~ Day04.to_regex("?rv")
  end

  test "instruction candidate proposals" do
    assert Day04.candidates("?rv") == ["rrv", "orv", "yrv", "grv", "brv", "vrv"]
  end

  test "regex matching" do
    regex = Day04.to_regex("?vr")
    assert Day04.match?("rv", 3, regex)
    refute Day04.match?("", 3, regex)
  end
end
