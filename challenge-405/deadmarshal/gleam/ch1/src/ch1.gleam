import gleam/string

pub fn single_character_delta(s: String, t: String) -> Bool {
  case string.length(s) - string.length(t) {
    d if d < 0 -> single_character_delta(t, s)
    d if d > 1 -> False
    d -> delta(string.to_graphemes(s), string.to_graphemes(t), d)
  }
}

fn delta(s: List(String), t: List(String), d: Int) -> Bool {
  case s, t, d {
    [c1, ..s], [c2, ..t], d if c1 == c2 -> delta(s, t, d)
    [_, ..s], [_, ..t], 0 -> s == t
    [_, ..s], t, 1 -> s == t
    _, _, _ -> False
  }
}
