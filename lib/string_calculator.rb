class StringCalculator
  def add(numbers)
    return 0 if numbers.nil? || numbers == ""
    Integer(numbers)
  rescue ArgumentError
    0
  end
end
