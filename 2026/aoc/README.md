# Advent of Code (Elixir)

## Layout

- `lib/aoc/dayXX.ex` — solution modules, each exposing `part_1(input)` and `part_2(input)`.
- `test/aoc/dayXX_test.exs` — ExUnit tests for each day.
- `test/fixtures/dayXX/` — named sample inputs used by tests (committed).
- `inputs/dayXX.txt` — your personal puzzle input (git-ignored).
- `lib/aoc/` — shared helpers such as `AoC.Input`.

## Run a day

Put your puzzle input in `inputs/day01.txt`, then implement `AoC.Day01.part_1/1` and
`part_2/1` in `lib/aoc/day01.ex`. Run both parts with:

```sh
mix aoc 1
```

The day can be any number from 1 to 25. Add another day's module and matching
input/fixture using the same zero-padded filenames, such as `day02.txt`.

## Run tests

```sh
mix test
```

In each day's test, load the default sample with `AoC.Input.read(1, :test)` or
a named fixture with `AoC.Input.read_test(1, "part1")`. Store named fixtures as
`test/fixtures/day01/part1.txt`, `part2.txt`, etc. Puzzle solutions take the
input string directly, so tests do not need to access your private puzzle input.
