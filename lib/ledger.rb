require_relative "expense"
require "bigdecimal"

class Ledger

  def initialize(expenses=[])
    @expenses = expenses
  end
  
  def add(expense)
    @expenses.push(expense)
  end
  
  def list()
    @expenses.each do |e|
      puts e.to_s()
    end
  end
  
  def get_category_totals(data)
    cats = {}
    data.each do |e|
      cats[e.category] = cats.fetch(e.category, 0) + e.amount
    end
    cats
  end
  
  def summary()
    total = BigDecimal("0")
    @expenses.each do |e|
      total += e.amount
    end

    cat_totals = get_category_totals(@expenses)
    cat_totals.each do |cat, cat_total|
      cat_totals[cat] = format("$%.2f", cat_total)
    end
    puts "Total = $#{format("%.2f", total)} \nCategory Totals"
    cat_totals.each do |k, v|
      puts "#{format("Category Name: %-15s $Total: %10s", k, v)}"
    end
  end
end