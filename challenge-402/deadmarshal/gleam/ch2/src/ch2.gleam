import gleam/int
import gleam/list
import gleam/string

pub fn circular_string_rotations(
  str: String,
  dirs: List(#(Int, Int)),
) -> String {
  let n = string.length(str)
  let net =
    list.fold(dirs, 0, fn(acc, d) {
      case d {
        #(0, a) -> acc + a
        #(_, a) -> acc - a
      }
    })
  case int.modulo(net, n) {
    Ok(shift) -> string.drop_start(str, shift) <> string.slice(str, 0, shift)
    Error(_) -> str
  }
}
