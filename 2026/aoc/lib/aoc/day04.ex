defmodule AoC.Day04 do
  @colors "roygbv"

  def part_1(_barcodes) do
  end

  def start(barcode) do
    candidates = candidates(String.slice(barcode, 0, 1))
    x(candidates, barcode)
  end

  def x([instructions | queue], barcode) do
    IO.inspect(instructions, label: "instructions:")

    if works?(instructions, barcode) do
      IO.inspect(instructions, label: "Solution:")
      String.length(instructions)
    else
      length = String.length(instructions)
      queue = queue ++ candidates(String.slice(barcode, 0, length + 1))
      IO.inspect(queue, label: "queue:")
      x(queue, barcode)
    end
  end

  def part_2(_barcodes) do
  end

  def to_regex(barcode) do
    val =
      barcode
      |> String.graphemes()
      |> Enum.map(fn char ->
        case char do
          "?" -> "[" <> @colors <> "]"
          _ -> char
        end
      end)
      |> Enum.join()

    Regex.compile!(val)
  end

  @doc """
  Given one barcode, return the options where the first ? was replaced with different colors.
  """
  def candidates(barcode) do
    if not String.contains?(barcode, "?") do
      [barcode]
    end

    for char <- @colors |> String.graphemes(),
        do: String.replace(barcode, "?", char, global: false)
  end

  defp expand(instructions, length) do
    String.pad_trailing(instructions, length, instructions)
  end

  def works?(instructions, barcode) do
    expand(instructions, String.length(barcode)) =~ to_regex(barcode)
  end
end
