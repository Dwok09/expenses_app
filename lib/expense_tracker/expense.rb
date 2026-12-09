require "date"
require "bigdecimal"
require_relative "errors"

module ExpenseTracker
  class Expense
    attr_reader :amount, :category, :description, :date
    
    def initialize(amount, category, description, date=Date.today)
      raise InvalidExpenseError, "Not a valid amount" unless (!amount.nil? && amount.finite? && amount.positive?)
      @amount = amount
      raise InvalidExpenseError, "Category cannot be empty" if blank?(category)
      @category = category
      raise InvalidExpenseError, "Description cannot be empty" if blank?(description)
      @description = description
      raise InvalidExpenseError, "Not a valid date" unless date.is_a?(Date)
      @date = date
    end
  
    def to_s
      ("Amount: #{format("$%.2f", @amount)} Category: #{@category} Description: #{@description} Date: #{@date}")
    end
  
    def to_h
      {amount: @amount.to_s("F"), category: @category, description: @description, date: @date.strftime("%Y-%m-%d")}
    end
  
    def self.from_h(h)
      Expense.new(BigDecimal(h[:amount]), h[:category], h[:description], Date.iso8601(h[:date]))
    end
    
    def self.parse_decimal(number)
      begin
        return BigDecimal(number).round(2, :half_up)
      rescue ArgumentError => e
        return nil
      end
    end
  
    private
    
    def blank?(str)
      str.nil? || str.strip.empty?
    end
  end
end