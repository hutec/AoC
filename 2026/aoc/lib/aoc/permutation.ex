defmodule Permutations do
  def of(string) when is_binary(string) do
    string
    |> String.graphemes()
    |> of()
  end

  def of(sequence) when is_list(sequence) do
    sequence
    |> permute()
    |> Enum.map(&Enum.join/1)
  end

  defp permute([]), do: [[]]

  defp permute(chars) do
    for char <- Enum.uniq(chars),
        rest <- permute(List.delete(chars, char)),
        do: [char | rest]
  end
end
