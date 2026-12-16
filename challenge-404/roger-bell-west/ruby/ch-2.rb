#! /usr/bin/ruby

def totaldistance(a)
  kbd = Hash.new
  ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
   'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
   'z', 'x', 'c', 'v', 'b', 'n', 'm'].each_with_index do |c, i|
    kbd[c] = i
  end
  tot = 0
  cl = a.chars
  cl.unshift('q')
  cl.each_cons(2) do |c|
    tot += (kbd[c[0]] - kbd[c[1]]).abs
  end
  tot
end

require 'test/unit'

class TestTotaldistance < Test::Unit::TestCase

  def test_ex1
    assert_equal(9, totaldistance('top'))
  end

  def test_ex2
    assert_equal(14, totaldistance('reed'))
  end

  def test_ex3
    assert_equal(29, totaldistance('zap'))
  end

  def test_ex4
    assert_equal(0, totaldistance('qqq'))
  end

  def test_ex5
    assert_equal(3, totaldistance('wer'))
  end

end
