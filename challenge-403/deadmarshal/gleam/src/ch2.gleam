import gleam/list
import gleam/string

pub fn balanced_number(s: String) -> Bool {
  let res =
    s
    |> string.to_utf_codepoints()
    |> list.fold(0, fn(acc, e) { string.utf_codepoint_to_int(e) - acc })
  res == 0
}
