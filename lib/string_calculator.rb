class StringCalculator
  def add(numbers)
    return 0 if numbers.nil? || numbers == ""

    s = numbers.to_s

    return Integer(s.strip) if s.strip =~ /\A-?\d+\z/

    delimiters = [",", "\n"]
    tokens = s.split(Regexp.union(delimiters))
    numbers_list = tokens.reject(&:empty?).map { |t| Integer(t.strip) }

    numbers_list.sum
  end
end
