require_relative "lib/expense_tracker"

def main
  if ENV.fetch("EXPENSES_STORE") == "sqlite"
    sqlite_file = ExpenseTracker::SqliteExpenseStore.new("#{__dir__}/data/expenses.db")
  else
    expense_file = ENV.fetch("EXPENSES_FILE", "#{__dir__}/data/expenses.json")
  end
  log_file = "#{__dir__}/log/expense_tracker.log"
  FileUtils.mkdir_p(File.dirname(log_file))
  logger = Logger.new(log_file)
  if sqlite_file
    cli = ExpenseTracker::Cli.new(sqlite_file, logger: logger)
  else
    cli = ExpenseTracker::Cli.new(ExpenseTracker::ExpenseStore(expense_file), logger: logger)
  end
  cli.run
rescue ExpenseTracker::StorageError => e
  abort(e.message)
end

main
