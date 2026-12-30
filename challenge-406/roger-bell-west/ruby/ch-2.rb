#! /usr/bin/ruby

def equalscore(a0)
  achar = 'a'.ord - 1
  a = a0.chars.map{|x| x.ord - achar}
  t = a.sum
  if t % 2 != 0
    return false
  end
  t2 = t / 2
  ta = 0
  a.each do |c|
    ta += c
    if ta == t2
      return true
    end
    if ta > t2
      break
    end
  end
  false
end

require 'test/unit'

class TestEqualscore < Test::Unit::TestCase

  def test_ex1
    assert_equal(true, equalscore('aa'))
  end

  def test_ex2
    assert_equal(false, equalscore('az'))
  end

  def test_ex3
    assert_equal(true, equalscore('fcba'))
  end

  def test_ex4
    assert_equal(true, equalscore('aaaa'))
  end

  def test_ex5
    assert_equal(false, equalscore('abed'))
  end

end
