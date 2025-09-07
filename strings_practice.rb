max_acres = 12
max_capital = 3000000
def inequalityConstraints(acres, capital)
  puts "Question (a) - Inequality Constraints:"
  puts "Number of acres cannot exceed: " + acres.to_s
	puts "Capital cannot exceed: " + capital.to_s
end
inequalityConstraints(max_acres, max_capital)
