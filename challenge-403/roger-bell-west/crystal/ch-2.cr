#! /usr/bin/crystal

def balancednumber(a)
  tot = 0
  a.chars.each do |d|
    tot = -tot + d.to_i
  end
  tot == 0
end

require "spec"
describe "balancednumber" do
  it "test_ex1" do
    balancednumber("11").should eq true
  end
  it "test_ex2" do
    balancednumber("4202").should eq true
  end
  it "test_ex3" do
    balancednumber("25").should eq false
  end
  it "test_ex4" do
    balancednumber("937186").should eq false
  end
  it "test_ex5" do
    balancednumber("998877").should eq true
  end
end
