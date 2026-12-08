class ExpenseException < StandardError
  def initialize(message, details)
    @message = message
    @details = details
  end
end

class InvalidExpenseError < ExpenseException
  def initialize(message, details)
    @message = message
    @details = details
  end
end

class StorageError < ExpenseException
  def initialize(message, details)
    @message = message
    @details = details
  end
end