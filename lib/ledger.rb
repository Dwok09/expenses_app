require_relative "expense"
require "bigdecimal"

class Ledger
  attr_accessor :expenses
  
  def initialize(expenses=[])
    @expenses = expenses
  end
  
  def add(expense)
    @expenses.push(expense)
  end
    
  def total_by_category()
    cats = {}
    @expenses.each do |e|
      cats[e.category] = cats.fetch(e.category, 0) + e.amount
    end
    cats
  end
  
  def total()
    @expenses.sum(BigDecimal("0"), &:amount)
  end
end