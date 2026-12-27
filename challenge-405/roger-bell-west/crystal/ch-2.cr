#! /usr/bin/crystal

def substringcounter(a0)
  t = 0
  a = a0.chars
  i = 0
  while true
    if i >= a0.size
      break
    end
    a0.size.downto(i + 1) do |j|
      if a[i .. j - 1].all? {|x| x == a[i]}
        tx = j - i
        t += tx * (tx + 1) / 2
        i = j
        break
      end
    end
  end
  t
end

require "spec"
describe "substringcounter" do
  it "test_ex1" do
    substringcounter("zzzz").should eq 10
  end
  it "test_ex2" do
    substringcounter("abcd").should eq 4
  end
  it "test_ex3" do
    substringcounter("xxyyxx").should eq 9
  end
  it "test_ex4" do
    substringcounter("bbbabbb").should eq 13
  end
  it "test_ex5" do
    substringcounter("m").should eq 1
  end
end
