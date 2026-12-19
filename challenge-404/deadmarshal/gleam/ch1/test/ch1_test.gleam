import ch1
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn vowel_extractor_test() {
  ["algorithm", "uoiea", "rhythms", "baaabaa", "z"]
  |> list.map(ch1.vowel_extractor)
  |> should.equal(["lgrthm", "", "rhythms", "bb", "z"])
}

