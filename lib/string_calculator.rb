class StringCalculator
  def add(numbers)
    return 0 if numbers.nil? || numbers == ""

    if numbers.strip =~ /\A-?\d+\z/
      return Integer(numbers.strip)
    end

    0
  end
end
