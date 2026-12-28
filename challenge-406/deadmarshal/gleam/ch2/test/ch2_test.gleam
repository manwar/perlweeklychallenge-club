import ch2
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn equal_score_test() {
  ["aa", "az", "fcba", "aaaa", "abed"]
  |> list.map(ch2.equal_score)
  |> should.equal([True, False, True, True, False])
}
