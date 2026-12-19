#! /usr/bin/ruby

def vowelextractor(a)
  a.gsub(/[aeiou]+/, "")
end

require 'test/unit'

class TestVowelextractor < Test::Unit::TestCase

  def test_ex1
    assert_equal('lgrthm', vowelextractor('algorithm'))
  end

  def test_ex2
    assert_equal('', vowelextractor('uoiea'))
  end

  def test_ex3
    assert_equal('rhythms', vowelextractor('rhythms'))
  end

  def test_ex4
    assert_equal('bb', vowelextractor('baaabaa'))
  end

  def test_ex5
    assert_equal('z', vowelextractor('z'))
  end

end
