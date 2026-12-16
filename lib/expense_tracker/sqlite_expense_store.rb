require "sqlite3"

module ExpenseTracker
  class SqliteExpenseStore
    def initialize(path)
      FileUtils.mkdir_p(File.dirname(path))
      @db = SQLite3::Database.new(path)
      @db.execute <<-SQL
        CREATE TABLE IF NOT EXISTS expenses (
          cents INTEGER,
          category TEXT,
          description TEXT, 
          date TEXT
        );
      SQL
    end
  
    def load()
      @db.execute("SELECT cents, category, description, date FROM expenses").map do |cents, category, description, date| 
        Expense.new(Money.from_cents(cents), category, description, Date.iso8601(date))
      end
    end

    def save(expenses)
      @db.transaction do
        @db.execute("DELETE FROM expenses")
        expenses.each do |expense|
          @db.execute("INSERT INTO expenses (cents, category, description, date) VALUES (?, ?, ?, ?)", [Money.to_cents(expense.amount), expense.category, expense.description, expense.date.iso8601])
        end
      end
    end
  end
end