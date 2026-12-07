import ch1
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn odd_letters_test() {
  [5, 33, 12, 204, 123]
  |> list.map(ch1.odd_letters)
  |> should.equal([4, 0, 4, 7, 5])
}
