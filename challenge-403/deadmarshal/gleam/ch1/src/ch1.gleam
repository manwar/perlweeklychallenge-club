import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string

pub fn odd_letters(n: Int) -> Int {
  let words =
    dict.from_list([
      #(0, "zero"),
      #(1, "one"),
      #(2, "two"),
      #(3, "three"),
      #(4, "four"),
      #(5, "five"),
      #(6, "six"),
      #(7, "seven"),
      #(8, "eight"),
      #(9, "nine"),
    ])

  n
  |> int.to_string()
  |> string.to_graphemes
  |> list.map(fn(d) {
    let assert Ok(digit) = int.parse(d)
    dict.get(words, digit) |> result.unwrap("")
  })
  |> string.concat()
  |> count_letters()
}

fn count_letters(s: String) -> Int {
  s
  |> string.to_graphemes
  |> list.fold(dict.new(), fn(acc, c) {
    dict.upsert(acc, c, fn(n) {
      case n {
        Some(i) -> i + 1
        None -> 1
      }
    })
  })
  |> dict.values()
  |> list.filter(fn(n) { n % 2 == 1 })
  |> list.length()
}
