#!/usr/bin/env ruby
require 'minitest/autorun'

def substring_counter(s)
  s.scan(/((.)\2*)/).sum do |run,_char|
    n = run.length
    n * (n + 1) / 2
  end
end

class SubstringCounterTest < Minitest::Test
  def test_single_long_run
    assert_equal 10, substring_counter('zzzz')
  end

  def test_no_repeats
    assert_equal 4, substring_counter('abcd')
  end

  def test_several_equal_runs
    assert_equal 9, substring_counter('xxyyxx')
  end

  def test_runs_of_different_lengths
    assert_equal 13, substring_counter('bbbabbb')
  end

  def test_single_character
    assert_equal 1, substring_counter('m')
  end
end

