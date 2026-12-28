import gleam/int
import gleam/list
import gleam/string

pub fn abbreviation_magic(s: String) -> String {
  case string.to_graphemes(s) {
    [first, _, _, ..] as chars -> {
      let assert Ok(last) = list.last(chars)
      first <> int.to_string(list.length(chars) - 2) <> last
    }
    _ -> s
  }
}
