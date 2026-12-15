#!/usr/bin/env elixir

defmodule PWC do
  def total_distance(str) do
    index = "qwertyuiopasdfghjklzxcvbnm"
    |> String.codepoints()
    |> Enum.zip(0..25)
    |> Map.new()

    str
    |> String.codepoints()
    |> Enum.reduce({0, 0}, fn c, {dist, last} ->
      { dist + abs(last - index[c]), index[c]}
    end)
    |> elem(0)
  end

  def solution(str) do
    IO.puts("Input: $str = \"#{str}\"")
    IO.puts("Output: #{total_distance(str)}")
  end
end

IO.puts("Example 1")
PWC.solution("top")

IO.puts("\nExample 2")
PWC.solution("reed")

IO.puts("\nExample 3")
PWC.solution("zap")

IO.puts("\nExample 4")
PWC.solution("qqq")

IO.puts("\nExample 5")
PWC.solution("wer")
