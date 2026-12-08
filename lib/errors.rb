class ExpenseError < StandardError
end

class InvalidExpenseError < ExpenseError
end

class StorageError < ExpenseError
end