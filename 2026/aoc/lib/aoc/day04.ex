defmodule AoC.Day04 do
  @colors "roygbv"

  def part_1(barcodes) do
    barcodes |> start |> Enum.sum()
  end

  def start(barcode) do
    x([""], barcode)
  end

  def x([instructions | queue], barcode) do
    length = String.length(instructions)

    cond do
      length > 0 and works?(instructions, barcode) ->
        length

      length == String.length(barcode) ->
        x(queue, barcode)

      true ->
        next_colors =
          case String.at(barcode, length) do
            "?" -> String.graphemes(@colors)
            color -> [color]
          end

        children = Enum.map(next_colors, &(instructions <> &1))
        x(queue ++ children, barcode)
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
