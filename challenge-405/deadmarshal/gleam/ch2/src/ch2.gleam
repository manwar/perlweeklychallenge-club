import gleam/list
import gleam/string

pub fn substring_counter(s: String) -> Int {
  s
  |> string.to_graphemes
  |> list.chunk(by: fn(c) { c })
  |> list.fold(0, fn(sum, group) {
    let n = list.length(group)
    sum + n * { n + 1 } / 2
  })
}
