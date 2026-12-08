require "date"
require "bigdecimal"

class Expense
  attr_reader :amount, :category, :description, :date
  
  def initialize(amount, category, description, date=nil)
    (BigDecimal(amount).finite? && BigDecimal(amount) > 0) ? @amount = amount : raise InvalidExpenseError
    raise InvalidExpenseError, "Category cannot be empty" if check_empty(category)
    @category = category
    raise InvalidExpenseError, "Description cannot be empty" if check_empty(description)
    @description = description
    check_empty(date) ? @date = Date.today : @date = date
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
    rescue => e
      raise InvalidExpense.new("Number entered is invalid", e)
    end
    return nil
  end

  private
  
  def blank?(str)
    str.strip.nil? || str.strip.empty?
  end
end