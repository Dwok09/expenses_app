require "json"
require "fileutils"
require_relative "expense"
require_relative "errors"

module ExpenseTracker
  class ExpenseStore
    def initialize(path)
      @path = path
    end
  
    def load()
      if File.file?(@path)
        begin
          raw_data = JSON.load_file(@path, symbolize_names: true)
          raw_data.map { |ex| Expense.from_h(ex) }
        rescue JSON::ParserError, KeyError, ArgumentError, TypeError, InvalidExpenseError => e
          raise StorageError, "Could not read #{@path}: #{e.message}"
        end
      else
        []
      end
    end
  
    def save(expenses)
      begin
        FileUtils.mkdir_p(File.dirname(@path))
        File.write(@path, JSON.pretty_generate(expenses.map { |expense| expense.to_h }))
      rescue SystemCallError => e
        raise StorageError, "Expenses not saved"
      end
    end
  end
end