import ch2
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn hello_world_test() {
  ["zzzz", "abcd", "xxyyxx", "bbbabbb", "m"]
  |> list.map(ch2.substring_counter)
  |> should.equal([10, 4, 9, 13, 1])
}
