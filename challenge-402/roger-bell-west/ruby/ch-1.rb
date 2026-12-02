#! /usr/bin/ruby

def lettersonlyhex(a0)
  a = a0.to_i
  v = []
  while true
    a, d = a.divmod(16)
    if d > 9
      v.push((55 + d).chr)
    elsif d == 0
      v.push('O')
    elsif d == 1
      v.push('I')
    else
      return ""
    end
    if a == 0
      break
    end
  end
  v.reverse.join
end

require 'test/unit'

class TestLettersonlyhex < Test::Unit::TestCase

  def test_ex1
    assert_equal('IO', lettersonlyhex('16'))
  end

  def test_ex2
    assert_equal('A', lettersonlyhex('10'))
  end

  def test_ex3
    assert_equal('ABC', lettersonlyhex('2748'))
  end

  def test_ex4
    assert_equal('', lettersonlyhex('4098'))
  end

  def test_ex5
    assert_equal('FFFFFFFFF', lettersonlyhex('68719476735'))
  end

end
