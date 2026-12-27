#! /usr/bin/ruby

def levenshtein_distance(str1, str2)
  n = str1.length
  m = str2.length
  max = n/2
  
  return m if 0 == n
  return n if 0 == m
  return n if (n - m).abs > max
  
  d = (0..m).to_a
  x = nil
  
  str1.each_char.with_index do |char1,i|
    e = i+1
    
    str2.each_char.with_index do |char2,j|
      cost = (char1 == char2) ? 0 : 1
      x = [ d[j+1] + 1, # insertion
            e + 1,      # deletion
            d[j] + cost # substitution
          ].min
      d[j] = e
      e = x
    end
    
    d[m] = x
  end
  
  x
end

def singlecharacterdelta(a, b)
  return levenshtein_distance(a, b) == 1
end

require 'test/unit'

class TestSinglecharacterdelta < Test::Unit::TestCase

  def test_ex1
    assert_equal(true, singlecharacterdelta('ab', 'acb'))
  end

  def test_ex2
    assert_equal(true, singlecharacterdelta('1203', '1213'))
  end

  def test_ex3
    assert_equal(true, singlecharacterdelta('a', ''))
  end

  def test_ex4
    assert_equal(false, singlecharacterdelta('cab', 'ad'))
  end

  def test_ex5
    assert_equal(false, singlecharacterdelta('abc', 'abc'))
  end

end
