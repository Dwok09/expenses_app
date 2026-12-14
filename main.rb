require_relative "lib/expense_tracker"
require "env"

def main
  expense_file = ENV.fetch('EXPENSES_FILE', "#{__dir__}/data/expenses.json")
  log_file = "#{__dir__}/log/expense_tracker.log" 
  FileUtils.mkdir_p(File.dirname(log_file))
  logger = Logger.new(log_file)
  cli = ExpenseTracker::Cli.new(expense_file, logger)
  cli.run
rescue ExpenseTracker::StorageError => e
  abort(e.message)
end

main
