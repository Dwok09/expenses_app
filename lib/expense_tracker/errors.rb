module ExpenseTracker
  class ExpenseTracker::Error < StandardError
  end
  
  class ExpenseTracker::InvalidExpenseError < ExpenseTracker::Error
  end
  
  class ExpenseTracker::StorageError < ExpenseTracker::Error
  end
end