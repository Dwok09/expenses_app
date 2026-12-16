require "activerecord"

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ":memory:")
ActiveRecord::Base.logger = Logger.new($stdout)

class CreateExpenses < ActiveRecord::Migration[1.0]
  def change
    create_table :expenses do |t|
      t.integer :cents
      t.text :category
      t.text :description
      t.text :date
    end
  end
end

class Expense < ActiveRecord::Base

end