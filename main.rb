require_relative "lib/expense_tracker"

def main
  sqlite_store = ExpenseTracker::SqliteExpenseStore.new("#{__dir__}/data/expenses.db")
  log_file = "#{__dir__}/log/expense_tracker.log"
  FileUtils.mkdir_p(File.dirname(log_file))
  logger = Logger.new(log_file)
  cli = ExpenseTracker::Cli.new(sqlite_store, logger: logger)
  cli.run
end

main
