#!/usr/bin/env ruby
require 'minitest/autorun'

def single_character_delta(a,b)
  t,s = [a,b].sort_by(&:length)
  d = s.length - t.length
  return false if d > 1
  i = (0...t.length).find{|j| s[j] != t[j]}
  return d == 1 unless i
  s[i+1..] == t[i+1-d..]
end

class SingleCharacterDeltaTest < Minitest::Test
  def test_insertion
    assert_equal true, single_character_delta('ab','acb')
  end

  def test_substitution
    assert_equal true, single_character_delta('1203','1213')
  end

  def test_deletion_to_empty
    assert_equal true, single_character_delta('a','')
  end

  def test_two_edits
    assert_equal false, single_character_delta('cab','ad')
  end

  def test_identical
    assert_equal false, single_character_delta('abc','abc')
  end
end

