require "bigdecimal"

module ExpenseTracker
  module Money
    def self.parse(amount)
      begin
        return BigDecimal(amount).round(2, :half_up)
      rescue ArgumentError => e
        return nil
      end
    end
  
    def self.format(amount)
      return Kernel.format("$%.2f", amount)
    end
  end
end