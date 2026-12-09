#! /usr/bin/ruby

def balancednumber(a)
  tot = 0
  a.chars.each do |d|
    tot = -tot + d.to_i
  end
  tot == 0
end

require 'test/unit'

class TestBalancednumber < Test::Unit::TestCase

  def test_ex1
    assert_equal(true, balancednumber('11'))
  end

  def test_ex2
    assert_equal(true, balancednumber('4202'))
  end

  def test_ex3
    assert_equal(false, balancednumber('25'))
  end

  def test_ex4
    assert_equal(false, balancednumber('937186'))
  end

  def test_ex5
    assert_equal(true, balancednumber('998877'))
  end

end
