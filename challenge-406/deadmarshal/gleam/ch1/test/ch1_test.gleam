import ch1
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn abbreviation_magic_test() {
  ["dig", "internationalization", "weekly", "perl", "challenge"]
  |> list.map(ch1.abbreviation_magic)
  |> should.equal(["d1g", "i18n", "w4y", "p2l", "c7e"])
}
