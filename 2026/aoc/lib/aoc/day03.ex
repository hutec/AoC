defmodule AoC.Day03 do
  def part_1(map) do
    # Extract tree coordinates
    coords =
      map
      |> String.split()
      |> Enum.with_index()
      |> Enum.flat_map(fn {line, row_index} ->
        trees_in_line(line)
        |> Enum.map(fn col_index -> {row_index, col_index} end)
      end)

    coords
    |> Enum.map(fn point ->
      coords
      |> row_pairs(point)
      |> Enum.count(fn {p1, p2} -> check_square(coords, p1, p2) end)
    end)
    |> Enum.sum()
  end

  def part_2(_program) do
  end

  def trees_in_line(line) do
    line
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.filter(fn {item, _index} -> item == "#" end)
    |> Enum.map(fn {_item, index} -> index end)
  end

  defp check_square(coords, {row1, col1}, {_row2, col2}) do
    length = col2 - col1
    bottom_left = {row1 + length, col1}
    bottom_right = {row1 + length, col2}
    Enum.member?(coords, bottom_left) and Enum.member?(coords, bottom_right)
  end

  defp row_pairs(coords, {row1, col1}) do
    coords
    |> Enum.filter(fn {row2, col2} -> row1 == row2 and col2 > col1 end)
    |> Enum.map(fn point -> {{row1, col1}, point} end)
  end
end
