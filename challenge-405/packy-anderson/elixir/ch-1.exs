#!/usr/bin/env elixir

defmodule PWC do
  Mix.install([{:difflib, "~> 0.1.0"}])

  def single_character_delta(source, target)
    when source == target, do: "false"

  def single_character_delta(source, target) do
    Difflib.SequenceMatcher.get_opcodes(source, target)
    |> Enum.filter(fn op -> elem(op, 0) != :equal end)
    |> length()
    |> then(fn n -> if n == 1, do: "true", else: "false" end)
  end

  def solution(source, target) do
    IO.puts( "Input: $source = \"#{source}\"")
    IO.puts( "       $target = \"#{target}\"")
    IO.puts("Output: #{single_character_delta(source, target)}")
  end
end

IO.puts("Example 1")
PWC.solution("ab", "acb")

IO.puts("\nExample 2")
PWC.solution("1203", "1213")

IO.puts("\nExample 3")
PWC.solution("a", "")

IO.puts("\nExample 4")
PWC.solution("cab", "ad")

IO.puts("\nExample 5")
PWC.solution("abc", "abc")

IO.puts("\nExample 6")
PWC.solution("abc", "cbad")

IO.puts("\nExample 7")
PWC.solution("1203", "112034")
