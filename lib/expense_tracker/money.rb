require "bigdecimal"

module ExpenseTracker
  module Money
    def self.parse(amount)
      BigDecimal(amount).round(2, :half_up)
    rescue ArgumentError
      nil
    end

    def self.format(amount)
      Kernel.format("$%.2f", amount)
    end

    def self.from_cents(cents)
      BigDecimal(cents) / 100
    end

    def self.to_cents(amount)
      amount * 100
    end
  end
end
