defmodule AoC.Day03 do
  @moduledoc """
  General idea is
    1) finding all tree coordinates.
    2) pick top left coordinate, select candidates for top right (different for part 1 and 2)
    3) complete square and check if all corners are available
  """
  def part_1(map) do
    coords = extract_coordinates(map)

    coords
    |> Enum.map(fn point ->
      coords
      |> row_candidates(point)
      |> Enum.count(fn {p1, p2} -> check_square(coords, p1, p2) end)
    end)
    |> Enum.sum()
  end

  # Difference is that candidates are in the 90 degree angle
  def part_2(map) do
    coords = extract_coordinates(map)

    coords
    |> Enum.map(fn point ->
      coords
      |> angle_candidates(point)
      |> Enum.count(fn {p1, p2} -> check_square(coords, p1, p2) end)
    end)
    |> Enum.sum()
  end

  def trees_in_line(line) do
    line
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.filter(fn {item, _index} -> item == "#" end)
    |> Enum.map(fn {_item, index} -> index end)
  end

  defp check_square(coords, {row1, col1}, {row2, col2}) do
    d_row = row2 - row1
    d_col = col2 - col1

    bottom_left = {row1 + d_col, col1 - d_row}
    bottom_right = {row2 + d_col, col2 - d_row}

    Enum.member?(coords, bottom_left) and Enum.member?(coords, bottom_right)
  end

  defp row_candidates(coords, {row1, col1}) do
    coords
    |> Enum.filter(fn {row2, col2} -> row1 == row2 and col2 > col1 end)
    |> Enum.map(fn point -> {{row1, col1}, point} end)
  end

  defp angle_candidates(coords, {row1, col1}) do
    coords
    |> Enum.filter(fn {row2, col2} -> row1 <= row2 and col2 > col1 end)
    |> Enum.map(fn point -> {{row1, col1}, point} end)
  end

  defp extract_coordinates(map) do
    map
    |> String.split()
    |> Enum.with_index()
    |> Enum.flat_map(fn {line, row_index} ->
      trees_in_line(line)
      |> Enum.map(fn col_index -> {row_index, col_index} end)
    end)
  end
end
