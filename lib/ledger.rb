require_relative "expense"
require "bigdecimal"

def add()
  while true
    puts "Enter the amount: "
    amount = gets.chomp.strip
    valid, amount = valid_number?(amount)
    if valid
      puts "Enter the description: "
      desc = gets.chomp
      puts "Enter the category: "
      cat = gets.chomp.downcase.strip
      return Expense.new(amount, cat, desc)
    end
  end
end

def valid_number?(number)
  begin
    number = BigDecimal(number)
    return true, number if number > 0
    puts "Please enter a number greater than 0."
    return false, nil
  rescue ArgumentError => e
    puts "Please enter a valid number."
    return false, nil
  end
end

def list(data)
  data.each do |e|
    puts e.to_s()
  end
end

def get_category_totals(data)
  cats = {}
  data.each do |e|
    cats[e.category] = cats.fetch(e.category, 0) + e.amount
  end
  return cats
end

def summary(data)
  total = 0
  cat_totals = get_category_totals(data)
  data.each do |e|
    total += e.amount
  end
  cat_totals.each do |cat, cat_total|
    cat_totals[cat] = cat_total.to_s("F")
  end
  puts "Total = #{total.to_s("F")} \nCategory Totals = #{cat_totals}"
end