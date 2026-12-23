#! /usr/bin/ruby

def substringcounter(a0)
  t = 0
  a = a0.chars
  i = 0
  while true do
    if i >= a0.size
      break
    end
    a0.size.downto(i + 1) do |j|
      if a.slice(i .. j - 1).all? {|x| x == a[i]}
        tx = j - i
        t += tx * (tx + 1) / 2
        i = j
        break
      end
    end
  end
  t
end

require 'test/unit'

class TestSubstringcounter < Test::Unit::TestCase

  def test_ex1
    assert_equal(10, substringcounter('zzzz'))
  end

  def test_ex2
    assert_equal(4, substringcounter('abcd'))
  end

  def test_ex3
    assert_equal(9, substringcounter('xxyyxx'))
  end

  def test_ex4
    assert_equal(13, substringcounter('bbbabbb'))
  end

  def test_ex5
    assert_equal(1, substringcounter('m'))
  end

end
