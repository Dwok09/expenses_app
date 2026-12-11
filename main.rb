require_relative "lib/expense_tracker"

def main
  cli = ExpenseTracker::Cli.new("#{__dir__}/data/expenses.json")
  cli.run
rescue ExpenseTracker::StorageError => e
  abort(e.message)
end

main
