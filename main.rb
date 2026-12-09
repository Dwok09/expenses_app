require_relative "lib/ledger"
require_relative "lib/expense"
require_relative "lib/expense_store"

def main()
  begin
    store = ExpenseStore.new("#{__dir__}/data/expenses.json")
    ledger = Ledger.new(store.load)
  rescue StorageError => e
    abort(e.message)
  end
  loop do
    puts "1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit"
    option = gets.chomp
    case option
    when "1"
      loop do
        begin
          puts("Enter the amount: ")
          amount = gets.chomp
          amount = Expense.parse_decimal(amount)
          unless amount && amount.positive?
            puts "Number must be valid and positive"
            next
          end
          puts "Enter the description: "
          desc = gets.chomp
          puts "Enter the category: "
          cat = gets.chomp.downcase
          ledger.add(Expense.new(amount, cat, desc))
          begin
            store.save(ledger.expenses)
          rescue StorageError => e
            puts "Expenses not save. " + e.message
          end
          break
        rescue InvalidExpenseError => e
          puts e.message
        end
      end    
    when "2" then puts(ledger.expenses)
    when "3" then puts(format("$%.2f", ledger.total))
    when "4"
      ledger.total_by_category.each do |k, v|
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