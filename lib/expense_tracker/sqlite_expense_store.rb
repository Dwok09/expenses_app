require "sqlite3"

Module ExpenseTracker
  class ExpenseStore
    def initialize(path: "../data/expenses.db")
      db = SQLite3::Database.new(path)
      db.execute <<-SQL
        CREATE TABLE IF NOT EXISTS expenses (
          cents INTEGER,
          category TEXT,
          description TEXT, 
          date TEXT
        );
      SQL
    end
  
    def load()
      db.execute("SELECT * FROM expenses").map { |row| Expense.from_h(row) }
    end
  
    def save()
  
    end
  end
end