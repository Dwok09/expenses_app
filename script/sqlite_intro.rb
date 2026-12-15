require "sqlite3"

db = SQLite3::Database.new "data/test.db"

rows = db.execute <<-SQL
  create table expenses (
    dollars int,
    cents int,
    category text,
    description text, 
    date text
  );
SQL

db.execute("INSERT INTO expenses (dollars, cents, category, description, date) VALUES (?, ?, ?, ?, ?)", [10, 0, "food", "lunch", "2026-12-12"])
db.execute("INSERT INTO expenses (dollars, cents, category, description, date) VALUES (?, ?, ?, ?, ?)", [15, 33, "food", "dinner", "2026-10-05"])
db.execute("INSERT INTO expenses (dollars, cents, category, description, date) VALUES (?, ?, ?, ?, ?)", [5, 6, "shopping", "toy", "2025-01-10"])

puts(db.execute("SELECT * FROM expenses GROUP BY category"))
