require "date"
require "bigdecimal"

class Expense
  attr_accessor :amount, :category, :description, :date
  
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

  def self.parse_decimal(number)
    begin
      number = BigDecimal(number).round(2, :half_up)
      return number if number > 0 && number.finite?
    rescue ArgumentError => e
      puts "Please enter a valid number."
      return nil
    end
    return nil
  end
end