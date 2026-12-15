require "sqlite3"

db = SQLite3::Database.new(":memory:")

rows = db.execute <<-SQL
  create table expenses (
    cents int,
    category text,
    description text, 
    date text
  );
SQL

db.execute("INSERT INTO expenses (cents, category, description, date) VALUES (?, ?, ?, ?)", [1000, "food", "lunch", "2026-12-12"])
db.execute("INSERT INTO expenses (cents, category, description, date) VALUES (?, ?, ?, ?)", [1533, "food", "dinner", "2026-10-05"])
db.execute("INSERT INTO expenses (cents, category, description, date) VALUES (?, ?, ?, ?)", [560, "shopping", "toy", "2025-01-10"])

db.execute("SELECT category, SUM(cents) FROM expenses GROUP BY category").each do |row|
  row[1] = BigDeciaml(row[1]) / 100
  p row
end

db.execute("SELECT * FROM expenses WHERE category = ?", ["food"]).each do |row|
  p row
end
