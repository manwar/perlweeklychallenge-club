#!/usr/bin/env elixir

defmodule PWC do
  def balanced_number(num) do
    0..(String.length(num) - 1)
    |> Enum.reduce(%{}, fn i, sum ->
      n = String.at(num, i) |> String.to_integer()
      Map.update(sum, rem(i, 2), n, &(&1 + n))
    end)
    |> then(fn sum ->
      if sum[0] == sum[1], do: "true", else: "false"
    end)
  end

  def solution(num) do
    IO.puts("Input: $num = \"#{num}\"")
    IO.puts("Output: #{balanced_number(num)}")
  end
end

IO.puts("Example 1")
PWC.solution("11")

IO.puts("\nExample 2")
PWC.solution("4202")

IO.puts("\nExample 3")
PWC.solution("25")

IO.puts("\nExample 4")
PWC.solution("937186")

IO.puts("\nExample 5")
PWC.solution("998877")
