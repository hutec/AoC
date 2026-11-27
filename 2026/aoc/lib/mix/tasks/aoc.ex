defmodule Mix.Tasks.Aoc do
  use Mix.Task
  alias AoC.Input

  @shortdoc "Run a day's Advent of Code solutions"

  @impl Mix.Task
  def run([day]) do
    Mix.Task.run("app.start")
    day = Input.normalize_day!(day)
    module = Module.concat(AoC, "Day#{day}")

    unless Code.ensure_loaded?(module) do
      Mix.raise(
        "No solution module #{inspect(module)}; create lib/aoc/day#{day |> String.downcase()}.ex"
      )
    end

    input = AoC.Input.read(day)
    IO.puts("Day #{day} — Part 1: #{apply(module, :part_1, [input])}")
    IO.puts("Day #{day} — Part 2: #{apply(module, :part_2, [input])}")
  end

  def run(_args), do: Mix.raise("Usage: mix aoc DAY (for example: mix aoc 1)")
end
