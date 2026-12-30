#! /usr/bin/ruby

def abbreviationmagic(a)
  if a.size <= 2
    return a
  else
    ac = a.chars
    b = ""
    b += ac[0]
    b += (ac.size - 2).to_s
    b += ac[-1]
    return b
  end
end

require 'test/unit'

class TestAbbreviationmagic < Test::Unit::TestCase

  def test_ex1
    assert_equal('d1g', abbreviationmagic('dig'))
  end

  def test_ex2
    assert_equal('i18n', abbreviationmagic('internationalization'))
  end

  def test_ex3
    assert_equal('w4y', abbreviationmagic('weekly'))
  end

  def test_ex4
    assert_equal('p2l', abbreviationmagic('perl'))
  end

  def test_ex5
    assert_equal('c7e', abbreviationmagic('challenge'))
  end

end
