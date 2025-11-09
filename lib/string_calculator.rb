class StringCalculator
  def add(numbers)
    return 0 if numbers.nil? || numbers == ""

    s = numbers.to_s

    delimiters = [",", "\n"]

    if s.start_with?("//")
      header, rest = s.split("\n", 2)
      custom = header[2..-1] || ""
      delimiters = [custom]
      s = rest || ""
    end

    tokens = s.split(Regexp.union(delimiters))
    numbers_list = tokens.reject(&:empty?).map { |t| Integer(t.strip) }

    negatives = numbers_list.select { |n| n < 0 }
    if negatives.any?
      raise ArgumentError, "negative numbers not allowed #{negatives.join(',')}"
    end

    numbers_list.sum
  end
end
