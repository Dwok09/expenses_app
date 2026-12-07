require_relative "lib/ledger"
require_relative "lib/expense"
require_relative "lib/expense_store"

def main()
  # Store is the storage for our data (currently using json files).
  # Current expenses is a list.
  store = ExpenseStore.new("#{__dir__}/data/expenses.json")
  current_expenses = Ledger.new(store.load)
  loop do
    puts "1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit"
    option = gets.chomp
    case option
    when "1"
      loop do
        puts("Enter the amount: ")
        amount = gets.chomp
        amount = Expense.parse_decimal(amount)
        if amount
          puts "Enter the description: "
          desc = gets.chomp
          puts "Enter the category: "
          cat = gets.chomp.downcase
          current_expenses.add(Expense.new(amount, cat, desc))
          store.save(current_expenses.expenses)
          break
        else
          puts "Please enter a valid number."
        end
      end
      
    when "2" then puts(current_expenses.expenses)
    when "3" then puts(format("$%.2f", current_expenses.total))
    when "4"
      current_expenses.total_by_category.each do |k, v|
        puts "Category: #{format("%-10s", k)} Total: #{format("$%.2f", v)}\n"
      end
    when "5"
      puts "Exiting application."
      break
    else
      puts "Please make a valid selection."
    end
  end
end

main()