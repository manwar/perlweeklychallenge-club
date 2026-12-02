#! /usr/bin/crystal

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

require "spec"
describe "circularstringrotations" do
  it "test_ex1" do
    circularstringrotations("hello", [[1, 3], [0, 3]]).should eq "hello"
  end
  it "test_ex2" do
    circularstringrotations("abcd", [[1, 6]]).should eq "cdab"
  end
  it "test_ex3" do
    circularstringrotations("coding", [[0, 4], [1, 2]]).should eq "dingco"
  end
  it "test_ex4" do
    circularstringrotations("planet", [[0, 11], [1, 4], [0, 2]]).should eq "netpla"
  end
  it "test_ex5" do
    circularstringrotations("z", [[0, 5], [1, 9]]).should eq "z"
  end
  it "test_ex6" do
    circularstringrotations("jubilee", [[0, 12], [1, 3], [0, 9]]).should eq "leejubi"
  end
end
