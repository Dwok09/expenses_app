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
      expense_list = raw_data.map { |ex| Expense.from_h(ex) }
    else
      []
    end
  end

  def save(list)
    FileUtils.mkdir_p(File.dirname(@path))
    File.write(@path, JSON.pretty_generate(list.map { |expense| expense.to_h }))
  end
end