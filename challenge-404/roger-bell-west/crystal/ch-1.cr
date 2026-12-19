#! /usr/bin/crystal

def vowelextractor(a)
  a.gsub(/[aeiou]+/, "")
end

require "spec"
describe "vowelextractor" do
  it "test_ex1" do
    vowelextractor("algorithm").should eq "lgrthm"
  end
  it "test_ex2" do
    vowelextractor("uoiea").should eq ""
  end
  it "test_ex3" do
    vowelextractor("rhythms").should eq "rhythms"
  end
  it "test_ex4" do
    vowelextractor("baaabaa").should eq "bb"
  end
  it "test_ex5" do
    vowelextractor("z").should eq "z"
  end
end
