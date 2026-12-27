import ch1
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn single_character_delta_test() {
  [
    #("ab", "acb"),
    #("1203", "1213"),
    #("a", ""),
    #("cab", "ad"),
    #("abc", "abc"),
  ]
  |> list.map(fn(p) {
    let #(s, t) = p
    ch1.single_character_delta(s, t)
  })
  |> should.equal([True, True, True, False, False])
}
