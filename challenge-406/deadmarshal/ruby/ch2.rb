#!/usr/bin/env ruby
require "minitest/autorun"

def equal_score(s)
  scores = s.each_char.map {|c| c.ord - "a".ord + 1}
  sum = scores.sum
  l = 0
  scores.pop
  scores.any? {|x| 2 * (l += x) == sum}
end

class TestEqualScore < Minitest::Test
  def test_examples
    [
      ["aa", true],
      ["az", false],
      ["fcba", true],
      ["aaaa", true],
      ["abed", false],
    ].each.with_index(1) do |(input, want), i|
      assert_equal want, equal_score(input), "Example #{i}"
    end
  end
end

