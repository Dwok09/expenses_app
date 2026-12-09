module ExpenseTracker
  def parse(amount)
    begin
      return BigDecimal(amount).round(2, :half_up)
    rescue ArgumentError => e
      return nil
    end
  end

  def format(amount)
    return format("$%.2f", amount)
  end
end