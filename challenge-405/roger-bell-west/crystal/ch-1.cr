#! /usr/bin/crystal

require "levenshtein"

def singlecharacterdelta(a, b)
  Levenshtein.distance(a, b) == 1
end

require "spec"
describe "singlecharacterdelta" do
  it "test_ex1" do
    singlecharacterdelta("ab", "acb").should eq true
  end
  it "test_ex2" do
    singlecharacterdelta("1203", "1213").should eq true
  end
  it "test_ex3" do
    singlecharacterdelta("a", "").should eq true
  end
  it "test_ex4" do
    singlecharacterdelta("cab", "ad").should eq false
  end
  it "test_ex5" do
    singlecharacterdelta("abc", "abc").should eq false
  end
end
