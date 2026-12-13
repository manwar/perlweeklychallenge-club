import ch2
import gleam/list
import gleeunit
import gleeunit/should

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn circular_string_rotations_test() {
  [
    #("hello", [#(1, 3), #(0, 3)]),
    #("abcd", [#(1, 6)]),
    #("coding", [#(0, 4), #(1, 2)]),
    #("planet", [#(0, 11), #(1, 4), #(0, 2)]),
    #("z", [#(0, 5), #(1, 9)]),
    #("jubilee", [#(0, 12), #(1, 3), #(0, 9)]),
  ]
  |> list.map(fn(p) {
    let #(s, l) = p
    ch2.circular_string_rotations(s, l)
  })
  |> should.equal(["hello", "cdab", "dingco", "netpla", "z", "leejubi"])
}

