import gleam/int
import gleam/list
import gleam/string

pub fn letters_only_hex(s: String) -> String {
  let assert Ok(n) = int.parse(s)
  let hex = int.to_base16(n)
  let has_digit =
    hex
    |> string.to_graphemes
    |> list.any(fn(c) { string.contains("23456789", c) })

  case has_digit {
    True -> ""
    False ->
      hex
      |> string.replace("1", "I")
      |> string.replace("0", "O")
  }
}
