require "date"
require "bigdecimal"

class Expense
  attr_reader :amount, :category, :description, :date
  
  def initialize(amount, category, description, date=nil)
    begin
      if BigDecimal(amount).finite? && BigDecimal(amount) > 0
        @amount = amount
      end
    rescue => e
      raise InvalidExpense.new("Number entered is invalid.", e)
    end
    if check_empty(category)
      raise InvalidExpense.new("Category cannot be blank", "Category is either blank or nil")
    @category = category
    if check_empty(description)
      raise InvalidExpense.new("Description cannot be blank", "Description is either blank or nil")
    @description = description
    if check_empty(date)
      @date = Date.today
    else
      @date = date
    end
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

  def self.check_empty(str)
    (str.nil? || str.empty?) ? True : False
end