class StringCalculator
  def add(numbers)
    return 0 if numbers.nil? || numbers == ""

    s = numbers.to_s.strip

    return Integer(s) if s =~ /\A-?\d+\z/

    tokens = s.split(",")
    numbers_list = tokens.reject(&:empty?).map { |t| Integer(t.strip) }

    numbers_list.sum
  end
end
