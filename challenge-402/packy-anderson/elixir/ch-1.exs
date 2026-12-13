#!/usr/bin/env elixir

defmodule PWC do
  def letters_only_hex(expr) do
    expr
    |> String.to_integer()
    |> Integer.to_string(16)
    |> String.replace(
      ["0", "1"],
      &if(&1 == "0", do: "O", else: "I")
    )
    |> then(&if &1 =~ ~r/^[ABCDEFIO]+$/, do: &1, else: "")
  end

  def solution(expr) do
    IO.puts("Input: $expr = \"#{expr}\"")
    IO.puts("Output: \"#{letters_only_hex(expr)}\"")
  end
end

IO.puts("Example 1")
PWC.solution("16")

IO.puts("\nExample 2")
PWC.solution("10")

IO.puts("\nExample 3")
PWC.solution("2748")

IO.puts("\nExample 4")
PWC.solution("4098")

IO.puts("\nExample 5")
PWC.solution("68719476735")
