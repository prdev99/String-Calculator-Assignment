# String Calculator (TDD kata) - Ruby RSpec

Run tests:
1. bundle install
2. bundle exec rspec --format documentation

Behavior:
- add("") => 0
- add("1") => 1
- add("1,5") => 6
- add("1,2,3,4") => 10
- add("1\n2,3") => 6
- add("//;\n1;2") => 3
- negative numbers raise ArgumentError with message:
  "negative numbers not allowed -1" or "negative numbers not allowed -4,-5"
  
TDD: tests were added in small steps (see git history).
