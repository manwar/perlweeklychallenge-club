#!/usr/bin/env elixir

defmodule PWC do
  @base ?a - 1

  defp equal_score_loop(s2, s1 \\ [])

  defp equal_score_loop([], _), do: "false"

  defp equal_score_loop([h | s2], s1) do
    s1 = s1 ++ [h]

    if Enum.sum(s1) == Enum.sum(s2) do
      "true"
    else
      equal_score_loop(s2, s1)
    end
  end

  def equal_score(str) do
    str
    |> String.to_charlist()
    |> Enum.map(&(&1 - @base))
    |> equal_score_loop()
  end

  def solution(str) do
    IO.puts("Input: $str = \"#{str}\"")
    IO.puts("Output: #{equal_score(str)}")
  end
end

IO.puts("Example 1")
PWC.solution("bb")

IO.puts("\nExample 2")
PWC.solution("az")

IO.puts("\nExample 3")
PWC.solution("fcba")

IO.puts("\nExample 4")
PWC.solution("aaaa")

IO.puts("\nExample 5")
PWC.solution("abed")
