defmodule AoC.Day04 do
  def part_1(barcodes) do
    barcodes |> String.split() |> Enum.map(&min_instruction(&1, 1)) |> Enum.sum()
  end

  def part_2(input) do
    input
    |> String.replace(~r/\R/, "")
    |> min_instruction(1)
  end

  def min_instruction(barcode, n) do
    pad_length = Integer.ceil_div(String.length(barcode), n) * n

    if(
      barcode
      |> String.pad_trailing(pad_length, "?")
      |> String.graphemes()
      |> Enum.chunk_every(n)
      |> Enum.zip()
      |> Enum.map(&all_equal?(&1))
      |> Enum.all?(&(&1 == true))
    ) do
      n
    else
      min_instruction(barcode, n + 1)
    end
  end

  defp all_equal?(values) do
    values
    |> Tuple.to_list()
    |> Enum.reject(&(&1 == "?"))
    |> Enum.uniq()
    |> length()
    |> Kernel.<=(1)
  end
end
