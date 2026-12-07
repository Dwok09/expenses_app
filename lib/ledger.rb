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
    return_string = ""
    @expenses.each do |e|
      return_string += e.to_s() + "\n"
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
    return_string = "Total = $#{format("%.2f", total)} \nCategory Totals\n"
    cat_totals.each do |k, v|
      return_string += "#{format("Category Name: %-15s Total: %10s", k, v)}\n"
    end
  end
end