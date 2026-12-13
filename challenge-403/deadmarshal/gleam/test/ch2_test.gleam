import ch2
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn balanced_number_test() {
  ["11", "4202", "25", "937186", "998877"]
  |> list.map(ch2.balanced_number)
  |> should.equal([True, True, False, False, True])
}
