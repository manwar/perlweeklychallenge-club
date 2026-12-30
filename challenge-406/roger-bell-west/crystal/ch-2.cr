#! /usr/bin/crystal

def equalscore(a0)
  achar = 'a'.ord - 1
  a = a0.chars.map{|x| x.ord - achar}
  t = a.sum
  if t % 2 != 0
    return false
  end
  t2 = t / 2
  ta = 0
  a.each do |c|
    ta += c
    if ta == t2
      return true
    end
    if ta > t2
      break
    end
  end
  false
end

require "spec"
describe "equalscore" do
  it "test_ex1" do
    equalscore("aa").should eq true
  end
  it "test_ex2" do
    equalscore("az").should eq false
  end
  it "test_ex3" do
    equalscore("fcba").should eq true
  end
  it "test_ex4" do
    equalscore("aaaa").should eq true
  end
  it "test_ex5" do
    equalscore("abed").should eq false
  end
end
