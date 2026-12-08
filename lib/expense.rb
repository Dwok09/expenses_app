require "date"
require "bigdecimal"

class Expense
  attr_reader :amount, :category, :description, :date
  
  def initialize(amount, category, description, date=nil)
    @amount = amount
    @category = category
    @description = description
    if date.nil?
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
      number = BigDecimal(number).round(2, :half_up)
      return number if number > 0 && number.finite?
    rescue ArgumentError
    end
    return nil
  end
end