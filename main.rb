require_relative "lib/expense_tracker"

def main
  if ENV.fetch("EXPENSES_STORE") == "sqlite"
    sqlite_file = ExpenseTracker::SqliteExpenseStore.new("#{__dir__}/data/expenses.db")
    log_file = "#{__dir__}/log/expense_tracker.log"
    FileUtils.mkdir_p(File.dirname(log_file))
    logger = Logger.new(log_file)
    cli = ExpenseTracker::Cli.new(sqlite_file, logger: logger)
    cli.run
  end
rescue ExpenseTracker::StorageError => e
  abort(e.message)
end

main
