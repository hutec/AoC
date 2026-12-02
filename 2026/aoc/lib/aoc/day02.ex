defmodule AoC.Day02 do
  def part_1(program) do
    pattern = String.graphemes("roygbv")

    # We start at r
    program = "r" <> String.trim(program)

    program
    |> String.graphemes()
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(fn [p1, p2] -> distance(pattern, p1, p2) end)
    |> Enum.sum()
  end

  @doc """
  Group all same colors for max distance.
  Then do DP to find optimal combination of groups.
  """
  def part_2(_program) do
  end

  def distance(pattern, p1, p2) when p1 == p2 do
    length(pattern)
  end

  def distance(pattern, p1, p2) do
    Integer.mod(
      Enum.find_index(pattern, &(&1 == p2)) - Enum.find_index(pattern, &(&1 == p1)),
      length(pattern)
    )
  end
end
