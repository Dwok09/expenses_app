require "date"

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
    ("Amount: #{@amount.to_s("F")} Category: #{@category} Description: #{@description} Date: #{@date}")
  end

  def self.parse_decimal(number)
    begin
      number = BigDecimal(number)
      return true, number if number > 0 && number.finite?
      puts "Please enter a number greater than 0 and finite."
      return false, nil
    rescue ArgumentError => e
      puts "Please enter a valid number."
      return false, nil
    end
  end
end