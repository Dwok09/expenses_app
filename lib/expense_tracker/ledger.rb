require_relative "expense"
require "bigdecimal"

module  ExpenseTracker
  class Ledger
    attr_reader :expenses
    
    def initialize(expenses)
      @expenses = expenses
    end
    
    def add(expense)
      @expenses.push(expense)
    end
      
    def total_by_category()
      @expenses.group_by(&:category).transform_values do |expenses|
        expenses.sum(&:amount)
      end
    end
    
    def total()
      @expenses.sum(BigDecimal("0"), &:amount)
    end
  end
end