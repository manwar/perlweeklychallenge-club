#!/usr/bin/env elixir

defmodule PWC do
  def substring_counter(str) do
    Regex.scan(~r/(.)\1*/, str)
    |> Enum.reduce(0, fn m, count ->
      n = m |> hd() |> String.length()
      count + trunc(n * (n + 1) / 2)
    end)
  end

  def solution(str) do
    IO.puts("Input: $str = \"#{str}\"")
    IO.puts("Output: #{substring_counter(str)}")
  end
end

IO.puts("Example 1")
PWC.solution("zzzz")

IO.puts("\nExample 2")
PWC.solution("abcd")

IO.puts("\nExample 3")
PWC.solution("xxyyxx")

IO.puts("\nExample 4")
PWC.solution("bbbabbb")

IO.puts("\nExample 5")
PWC.solution("m")
