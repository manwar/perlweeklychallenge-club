#!/usr/bin/env elixir

defmodule PWC do
  def abbr(str, len) when len <= 0, do: str

  def abbr(str, len) do
    String.first(str) <>
      Integer.to_string(len) <> String.last(str)
  end

  def abbreviation_magic(str) do
    abbr(str, String.length(str) - 2)
  end

  def solution(str) do
    IO.puts("Input: $str = \"#{str}\"")
    IO.puts("Output: \"#{abbreviation_magic(str)}\"")
  end
end

IO.puts("Example 1")
PWC.solution("dig")

IO.puts("\nExample 2")
PWC.solution("internationalization")

IO.puts("\nExample 3")
PWC.solution("weekly")

IO.puts("\nExample 4")
PWC.solution("perl")

IO.puts("\nExample 5")
PWC.solution("challenge")

IO.puts("\nToo Short")
PWC.solution("it")
