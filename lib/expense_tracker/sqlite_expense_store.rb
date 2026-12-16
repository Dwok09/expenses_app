require "sqlite3"

module ExpenseTracker
  class SqliteExpenseStore
    def initialize(path: "../data/expenses.db")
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
      @db.execute("SELECT * FROM expenses").map { |cents, category, description, date| Expense.new(Money.from_cents(cents), category, description, Date.iso8601(date)) }
    end
  
    def save()
  
    end
  end
end