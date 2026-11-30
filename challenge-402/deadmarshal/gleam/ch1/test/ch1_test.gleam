import ch1
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn letters_only_hex_test() {
  ["16", "10", "2748", "4098"]
  |> list.map(ch1.letters_only_hex)
  |> should.equal(["IO", "A", "ABC", ""])
}
