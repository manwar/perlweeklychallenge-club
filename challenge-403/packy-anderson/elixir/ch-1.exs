#!/usr/bin/env elixir

defmodule PWC do
  def bag(str), do: String.codepoints(str) |> Enum.frequencies()

  def num_bag(digit),
    do:
      Enum.at(
        [
          bag("zero"),
          bag("one"),
          bag("two"),
          bag("three"),
          bag("four"),
          bag("five"),
          bag("six"),
          bag("seven"),
          bag("eight"),
          bag("nine")
        ],
        digit
      )

  def odd_letters(int) do
    int
    |> Integer.to_string()
    |> String.codepoints()
    |> Enum.map(&String.to_integer(&1))
    |> Enum.reduce(%{}, fn digit, bag ->
      Map.merge(bag, num_bag(digit), fn _k, v1, v2 -> v1 + v2 end)
    end)
    |> Map.filter(fn {_k, v} -> rem(v, 2) != 0 end)
    |> Map.keys()
    |> length()
  end

  def solution(int) do
    IO.puts("Input: $int = #{int}")
    IO.puts("Output: #{odd_letters(int)}")
  end
end

IO.puts("Example 1")
PWC.solution(5)

IO.puts("\nExample 2")
PWC.solution(33)

IO.puts("\nExample 3")
PWC.solution(12)

IO.puts("\nExample 4")
PWC.solution(204)

IO.puts("\nExample 5")
PWC.solution(123)
