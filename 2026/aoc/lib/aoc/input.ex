defmodule AoC.Input do
  @moduledoc "Reads puzzle and test inputs from the project directories."

  @project_root Path.expand("../..", __DIR__)

  @doc "Read a day's puzzle input or the default sample fixture."
  def read(day, kind \\ :input)

  def read(day, :input),
    do: read_file(Path.join([@project_root, "inputs", "day#{normalize_day!(day)}.txt"]))

  def read(day, :test), do: read_test(day)
  def read(_day, kind), do: raise(ArgumentError, "unknown input kind: #{inspect(kind)}")

  @doc "Read a named test fixture, such as `:part1` or `:part2`."
  def read_test(day, fixture \\ "sample") when is_binary(fixture) do
    unless Regex.match?(~r/\A[a-zA-Z0-9_-]+\z/, fixture) do
      raise ArgumentError,
            "fixture name may contain only letters, numbers, underscores, and hyphens"
    end

    path =
      Path.join([
        @project_root,
        "test",
        "fixtures",
        "day#{normalize_day!(day)}",
        "#{fixture}.txt"
      ])

    read_file(path)
  end

  defp read_file(path) do
    case File.read(path) do
      {:ok, contents} -> String.trim(contents)
      {:error, :enoent} -> raise "Missing input file: #{Path.relative_to(path, @project_root)}"
      {:error, reason} -> raise "Could not read #{path}: #{:file.format_error(reason)}"
    end
  end

  def normalize_day!(day) when is_integer(day) and day in 1..25,
    do: day |> Integer.to_string() |> String.pad_leading(2, "0")

  def normalize_day!(day) when is_binary(day) do
    case Integer.parse(day) do
      {number, ""} when number in 1..25 -> normalize_day!(number)
      _ -> raise ArgumentError, "day must be a number from 1 to 25"
    end
  end

  def normalize_day!(_), do: raise(ArgumentError, "day must be a number from 1 to 25")
end
