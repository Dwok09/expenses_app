require "json"
require "fileutils"
require_relative "expense"

class ExpenseStore
  def initialize(path)
    @path = path
  end

  def load()
    if File.file?(@path)
      raw_data = JSON.load_file(@path, symbolize_names: true)
      raw_data.map { |ex| Expense.from_h(ex) }
    else
      []
    end
  end

  def save(expenses)
    FileUtils.mkdir_p(File.dirname(@path))
    File.write(@path, JSON.pretty_generate(expenses.map { |expense| expense.to_h }))
  end
end