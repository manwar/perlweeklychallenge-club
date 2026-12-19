import ch2
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn total_distance_test() {
  ["top", "reed", "zap", "qqq", "wer"]
  |> list.map(ch2.total_distance)
  |> should.equal([9, 14, 29, 0, 3])
}
