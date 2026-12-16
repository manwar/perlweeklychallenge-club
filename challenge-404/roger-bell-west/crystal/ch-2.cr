#! /usr/bin/crystal

def totaldistance(a)
  kbd = Hash(Char, Int32).new
  ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
   'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
   'z', 'x', 'c', 'v', 'b', 'n', 'm'].each_with_index do |c, i|
    kbd[c] = i
  end
  tot = 0
  cl = a.chars
  cl.unshift('q')
  cl.each_cons(2) do |c|
    tot += (kbd[c[0]] - kbd[c[1]]).abs
  end
  tot
end

require "spec"
describe "totaldistance" do
  it "test_ex1" do
    totaldistance("top").should eq 9
  end
  it "test_ex2" do
    totaldistance("reed").should eq 14
  end
  it "test_ex3" do
    totaldistance("zap").should eq 29
  end
  it "test_ex4" do
    totaldistance("qqq").should eq 0
  end
  it "test_ex5" do
    totaldistance("wer").should eq 3
  end
end
