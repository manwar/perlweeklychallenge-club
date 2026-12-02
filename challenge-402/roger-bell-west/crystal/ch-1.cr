#! /usr/bin/crystal

def lettersonlyhex(a0)
  a = a0.to_i64
  v = Array(Char).new
  while true
    a, d = a.divmod(16)
    if d > 9
      v.push((55 + d).chr)
    elsif d == 0
      v.push('O')
    elsif d == 1
      v.push('I')
    else
      return ""
    end
    if a == 0
      break
    end
  end
  v.reverse.join
end

require "spec"
describe "lettersonlyhex" do
  it "test_ex1" do
    lettersonlyhex("16").should eq "IO"
  end
  it "test_ex2" do
    lettersonlyhex("10").should eq "A"
  end
  it "test_ex3" do
    lettersonlyhex("2748").should eq "ABC"
  end
  it "test_ex4" do
    lettersonlyhex("4098").should eq ""
  end
  it "test_ex5" do
    lettersonlyhex("68719476735").should eq "FFFFFFFFF"
  end
end
