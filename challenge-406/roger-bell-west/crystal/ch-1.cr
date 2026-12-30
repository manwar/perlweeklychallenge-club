#! /usr/bin/crystal

def abbreviationmagic(a)
  if a.size <= 2
    return a
  else
    ac = a.chars
    b = ""
    b += ac[0]
    b += (ac.size - 2).to_s
    b += ac[-1]
    return b
  end
end

require "spec"
describe "abbreviationmagic" do
  it "test_ex1" do
    abbreviationmagic("dig").should eq "d1g"
  end
  it "test_ex2" do
    abbreviationmagic("internationalization").should eq "i18n"
  end
  it "test_ex3" do
    abbreviationmagic("weekly").should eq "w4y"
  end
  it "test_ex4" do
    abbreviationmagic("perl").should eq "p2l"
  end
  it "test_ex5" do
    abbreviationmagic("challenge").should eq "c7e"
  end
end
