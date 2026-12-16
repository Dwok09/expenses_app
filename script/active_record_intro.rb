require "active_record"

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ":memory:")
ActiveRecord::Base.logger = Logger.new($stdout)

class CreateExpenses < ActiveRecord::Migration[8.1]
  def change
    create_table :expenses do |t|
      t.integer :cents
      t.text :category
      t.text :description
      t.date :date
    end
  end
end

CreateExpenses.migrate(:up)

class Expense < ActiveRecord::Base
  validates :category, presence: true
  validates :cents, numericality: { only_integer: true, greater_than: 0 }
end

e1 = Expense.new(cents: 1000, category: "food", description: "lunch", date: "2020-01-01")
e1.save!