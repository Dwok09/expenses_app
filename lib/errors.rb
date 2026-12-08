class ExpenseError < StandardError
end

class InvalidExpenseError < ExpenseException
end

class StorageError < ExpenseException
end