#!/usr/bin/env elixir

defmodule PWC do
  import Enum

  def circular_string_rotations(dir, str, c \\ 1, s \\ [])

  def circular_string_rotations([], str, _count, shifts),
    do: {str, shifts}

  def circular_string_rotations(
        [[d, t] | dir],
        str,
        count,
        shifts
      ) do
    shifts = shifts ++ ["\nOperation #{count}: [#{d},#{t}]"]
    str = str |> String.graphemes()

    {str, shifts} =
      if d == 0 do
        # rotate left
        reduce(1..t, {str, shifts}, fn i, {str, shifts} ->
          str = tl(str) ++ [hd(str)]
          shifts = shifts ++ ["Left #{i}: #{join(str)}"]
          {str, shifts}
        end)
      else
        # rotate right
        reduce(1..t, {str, shifts}, fn i, {str, shifts} ->
          {last, rest} = List.pop_at(str, -1)
          str = [last] ++ rest
          shifts = shifts ++ ["Right #{i}: #{join(str)}"]
          {str, shifts}
        end)
      end

    circular_string_rotations(dir, join(str), count + 1, shifts)
  end

  def solution(str, directions) do
    dir =
      directions
      |> map(&"[#{at(&1, 0)}, #{at(&1, 1)}]")
      |> join(", ")

    IO.puts("Input: $str = \"#{str}\"")
    IO.puts("       @directions = (#{dir})")
    {out, shifts} = circular_string_rotations(directions, str)
    shifts = shifts |> join("\n")
    IO.puts("Output: \"#{out}\"\n#{shifts}")
  end
end

IO.puts("Example 1")
PWC.solution("hello", [[1, 3], [0, 3]])

IO.puts("\nExample 2")
PWC.solution("abcd", [[1, 6]])

IO.puts("\nExample 3")
PWC.solution("coding", [[0, 4], [1, 2]])

IO.puts("\nExample 4")
PWC.solution("planet", [[0, 11], [1, 4], [0, 2]])

IO.puts("\nExample 5")
PWC.solution("z", [[0, 5], [1, 9]])

IO.puts("\nExample 6")
PWC.solution("jubilee", [[0, 12], [1, 3], [0, 9]])
