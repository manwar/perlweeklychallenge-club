#! /usr/bin/ruby

def circularstringrotations(st, dir)
  roll = 0
  dir.each do |v|
    if v[0] == 0
      roll += v[1]
    else
      roll -= v[1]
    end
  end
  roll %= st.size
  while roll < 0
    roll += st.size
  end
  s1 = st + st
  s1[roll, st.size]
end

require 'test/unit'

class TestCircularstringrotations < Test::Unit::TestCase

  def test_ex1
    assert_equal('hello', circularstringrotations('hello', [[1, 3], [0, 3]]))
  end

  def test_ex2
    assert_equal('cdab', circularstringrotations('abcd', [[1, 6]]))
  end

  def test_ex3
    assert_equal('dingco', circularstringrotations('coding', [[0, 4], [1, 2]]))
  end

  def test_ex4
    assert_equal('netpla', circularstringrotations('planet', [[0, 11], [1, 4], [0, 2]]))
  end

  def test_ex5
    assert_equal('z', circularstringrotations('z', [[0, 5], [1, 9]]))
  end

  def test_ex6
    assert_equal('leejubi', circularstringrotations('jubilee', [[0, 12], [1, 3], [0, 9]]))
  end

end
