require_relative "spec_helper"
require_relative "../lib/string_calculator"

RSpec.describe StringCalculator do
  let(:calc) { StringCalculator.new }

  describe "#add" do
    it "returns 0 for empty string" do
      expect(calc.add("")).to eq 0
    end

    it "returns the number for a single number string" do
      expect(calc.add("1")).to eq 1
    end

    it "returns the sum for two comma-separated numbers" do
      expect(calc.add("1,5")).to eq 6
    end

    it "handles any amount of numbers" do
      expect(calc.add("1,2,3,4")).to eq 10
    end

    it "handles newlines between numbers" do
      expect(calc.add("1\n2,3")).to eq 6
    end

    it "supports single-character custom delimiter" do
      expect(calc.add("//;\n1;2")).to eq 3
    end

    it "raises an error for single negative number with the required message" do
      expect { calc.add("-1,2") }.to raise_error(ArgumentError, "negative numbers not allowed -1")
    end

    it "raises an error listing all negative numbers separated by commas" do
      expect { calc.add("2,-4,3,-5") }.to raise_error(ArgumentError, "negative numbers not allowed -4,-5")
    end
  end
end
