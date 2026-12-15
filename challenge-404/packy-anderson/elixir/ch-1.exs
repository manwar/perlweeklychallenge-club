#!/usr/bin/env elixir

defmodule PWC do
  def vowel_extractor(str) do
    str |> String.replace(~r/[aeiou]/, "")
  end

  def solution(str) do
    IO.puts("Input: $str = \"#{str}\"")
    IO.puts("Output: \"#{vowel_extractor(str)}\"")
  end
end

IO.puts("Example 1")
PWC.solution("algorithm")

IO.puts("\nExample 2")
PWC.solution("uoiea")

IO.puts("\nExample 3")
PWC.solution("rhythms")

IO.puts("\nExample 4")
PWC.solution("baaabaa")

IO.puts("\nExample 5")
PWC.solution("z")
