require_relative "lib/expense_tracker"

def main()
  cli = ExpenseTracker::Cli.new("data/expenses.json")
  cli.run
end

main()