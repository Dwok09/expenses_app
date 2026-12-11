require_relative "lib/expense_tracker"

def main
  cli = ExpenseTracker::Cli.new("#{__dir__}/data/expenses.json")
  cli.run
  resuce ExpenseTracker::StoreError => e
    abort(e.message)
end

main
