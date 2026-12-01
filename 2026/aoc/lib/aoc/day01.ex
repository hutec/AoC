defmodule AoC.Day01 do
  @moduledoc "Solutions for day 1. Both parts receive the input as a string."

  def part_1(input) do
    count(input, :desc)
  end

  def part_2(input) do
    count(input, :asc)
  end

  def count(input, order) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), order)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {key, _}, acc -> key * acc end)
  end
end
