max_acres = 12
max_capital = 3000000

def inequalityConstraints(acres, capital)
  puts "Question (a) - Inequality Constraints:"
  puts "Number of acres cannot exceed: " + acres.to_s
	puts "Capital cannot exceed: " + capital.to_s
end

def which_crops_to_plant(acres, capital)
  available_capital = capital
  profit = -capital
  number_of_bean_acres = 0
  number_of_maize_acres = 0
  acre_of_beans = 200000
  acre_of_maize = 300000
  profit_of_beans = 350000
  profit_of_maize = 500000
  while available_capital > acre_of_beans do
    if available_capital > acre_of_maize then
      number_of_maize_acres += 1 
      profit += profit_of_maize
      available_capital -= acre_of_maize
    else if available_capital > acre_of_beans then
      number_of_bean_acres += 1
      profit += profit_of_beans
      available_capital -= acre_of_beans
  else
    break
      end
    end
  end
  puts "Question (c) - Profit and number of acres per crop: "
  puts "Profit: " + profit.to_s
  puts "Number of maize acres: " + number_of_maize_acres.to_s
  puts "Number of bean acres: " + number_of_bean_acres.to_s
  puts "Remaining capital: " + available_capital.to_s
end


def probability(parts_one_element, total_parts)
  probability = 100.00/total_parts.to_f
  maize_parts = parts_one_element.to_f
  maize_probability = maize_parts * probability
  beans_parts = total_parts - maize_parts
  beans_probability = beans_parts * probability
  puts "Question (e) - Probability:"
  puts "Probability of choosing maize: " + maize_probability.to_s + "%"
  puts "Probability of choosing beans: " + beans_probability.to_s + "%"
end

inequalityConstraints(max_acres, max_capital)
which_crops_to_plant(max_acres, max_capital)
probability(2, 3)
