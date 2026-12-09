module ExpenseTracker
  class Error < StandardError
  end
  
  class InvalidExpenseError < Error
  end
  
  class StorageError < Error
  end
end