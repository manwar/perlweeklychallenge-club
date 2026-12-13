#! /usr/bin/ruby

def oddletters(a)
  digits = [
    "zero",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine"
  ]
  c = Hash.new
  c.default = 0
  a.to_s.chars.each do |d|
    digits[d.to_i].chars.each do |cc|
      c[cc] += 1
    end
  end
  c.values.select { |x| x % 2 != 0 }.size
end

require 'test/unit'

class TestOddletters < Test::Unit::TestCase

  def test_ex1
    assert_equal(4, oddletters(5))
  end

  def test_ex2
    assert_equal(0, oddletters(33))
  end

  def test_ex3
    assert_equal(4, oddletters(12))
  end

  def test_ex4
    assert_equal(7, oddletters(204))
  end

  def test_ex5
    assert_equal(5, oddletters(123))
  end

end
