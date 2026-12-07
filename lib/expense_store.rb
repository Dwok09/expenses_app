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
      expense_list = [] 
      raw_data.each do |ex|
        expense_list.push(Expense.from_h(ex))
      end
      return expense_list
    else
      []
    end
  end

# [{amount: 4, disc: "hi}, {amount: 6, desc: "hello}]
  def save(list)
    data_to_write = []
    list.each_with_index do |expense, index|
      data_to_write[index] = expense.to_h
    end
    FileUtils.mkdir_p(File.dirname(@path))
    File.write(@path, JSON.pretty_generate(data_to_write))
  end
end