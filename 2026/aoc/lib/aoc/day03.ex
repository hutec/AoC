defmodule AoC.Day03 do
  @moduledoc """
  Counts squares with a tree at every corner. Part 1 counts axis-aligned
  squares; part 2 also counts rotated squares.
  """

  def part_1(map) do
    coordinates = tree_coordinates(map)
    trees = MapSet.new(coordinates)

    for {_row, row_trees} <- Enum.group_by(coordinates, &elem(&1, 0)), reduce: 0 do
      count -> count + count_squares(row_trees, trees)
    end
  end

  def part_2(map) do
    coordinates = tree_coordinates(map)
    count_squares(coordinates, MapSet.new(coordinates))
  end

  def trees_in_line(line) do
    for {"#", column} <- line |> String.graphemes() |> Enum.with_index(), do: column
  end

  defp count_squares(candidates, trees) do
    # Each square has one clockwise edge that goes right without going up.
    for {row1, col1} = start <- candidates,
        {row2, col2} = finish <- candidates,
        row2 >= row1 and col2 > col1,
        square?(trees, start, finish),
        reduce: 0 do
      count -> count + 1
    end
  end

  defp square?(trees, {row1, col1}, {row2, col2}) do
    # Rotate the edge vector 90 degrees clockwise in grid coordinates.
    row_offset = col2 - col1
    col_offset = row1 - row2

    MapSet.member?(trees, {row1 + row_offset, col1 + col_offset}) and
      MapSet.member?(trees, {row2 + row_offset, col2 + col_offset})
  end

  defp tree_coordinates(map) do
    for {line, row} <- map |> String.split() |> Enum.with_index(),
        column <- trees_in_line(line) do
      {row, column}
    end
  end
end
