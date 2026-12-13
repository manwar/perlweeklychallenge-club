#! /usr/bin/crystal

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
  c = Hash(Char, Int32).new(default_value: 0)
  a.to_s.chars.each do |d|
    digits[d.to_i].chars.each do |cc|
      c[cc] += 1
    end
  end
  c.values.select { |x| x % 2 != 0 }.size
end

require "spec"
describe "oddletters" do
  it "test_ex1" do
    oddletters(5).should eq 4
  end
  it "test_ex2" do
    oddletters(33).should eq 0
  end
  it "test_ex3" do
    oddletters(12).should eq 4
  end
  it "test_ex4" do
    oddletters(204).should eq 7
  end
  it "test_ex5" do
    oddletters(123).should eq 5
  end
end
