import gleam/int
import gleam/list
import gleam/string

pub fn equal_score(s: String) -> Bool {
  let scores =
    string.to_utf_codepoints(s)
    |> list.map(fn(c) { string.utf_codepoint_to_int(c) - 96 })
  split(scores, 0, int.sum(scores))
}

fn split(scores: List(Int), left: Int, total: Int) -> Bool {
  case scores {
    [x, y, ..rest] -> {
      let new_left = left + x
      case 2 * new_left == total {
        True -> True
        False -> split([y, ..rest], new_left, total)
      }
    }
    _ -> False
  }
}
