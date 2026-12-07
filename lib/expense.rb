require "date"

class Expense
  attr_accessor :amount, :category, :description, :date
  
  def initialize(amount, category, description, date=nil)
    @amount = amount
    @category = category
    @description = description
    if date == nil
      @date = Date.today
    else
      date = date
    end
  end

  def to_s
    return ("Amount: #{@amount.to_s("F")} Category: #{@category} Description: #{@description} Date: #{@date}")
  end
end