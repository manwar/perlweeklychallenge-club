import gleam/list
import gleam/string

fn is_vowel(c: String) -> Bool {
  case c {
    "a" | "e" | "i" | "o" | "u" -> True
    "A" | "E" | "I" | "O" | "U" -> True
    _ -> False
  }
}

pub fn vowel_extractor(s: String) -> String {
  s
  |> string.to_graphemes
  |> list.filter(fn(c) { !is_vowel(c) })
  |> string.concat
}
