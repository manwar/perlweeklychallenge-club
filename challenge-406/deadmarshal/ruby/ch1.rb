#!/usr/bin/env ruby
require "minitest/autorun"

def abbreviation_magic(s)
  n = s.length
  return s if n < 2
  "#{s[0]}#{n-2}#{s[-1]}"
end

class TestAbbreviationMagic < Minitest::Test
  def test_examples
    [
      ["dig", "d1g"],
      ["internationalization", "i18n"],
      ["weekly", "w4y"],
      ["perl", "p2l"],
      ["challenge", "c7e"],
    ].each.with_index(1) do |(input, want), i|
      assert_equal want, abbreviation_magic(input), "Example #{i}"
    end
  end
end

