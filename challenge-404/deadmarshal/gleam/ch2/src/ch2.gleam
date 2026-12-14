import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string

const keyboard = "qwertyuiopasdfghjklzxcvbnm"

pub fn total_distance(s: String) -> Int {
  let positions =
    keyboard
    |> string.to_graphemes
    |> list.index_map(fn(key, i) { #(key, i) })
    |> dict.from_list

  let #(_prev, sum) =
    s
    |> string.to_graphemes
    |> list.fold(#(0, 0), fn(acc, c) {
      let #(prev, sum) = acc
      let idx = dict.get(positions, c) |> result.unwrap(-1)
      #(idx, sum + int.absolute_value(prev - idx))
    })
  sum
}
