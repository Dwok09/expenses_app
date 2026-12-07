require_relative "lib/ledger"
require_relative "lib/expense"

def main()
  current_expenses = Ledger.new
  loop do
    puts "1. Add expense\n2. List expenses\n3. Summary\n4. Quit\n"
    option = gets.chomp
    case option
    when "1"
      loop do
        puts("Enter the amount: ")
        amount = gets.chomp
        amount = Expense.parse_decimal(amount)
        if amount != nil
          puts "Enter the description: "
          desc = gets.chomp
          puts "Enter the category: "
          cat = gets.chomp.downcase
          expense = Expense.new(amount, cat, desc)
          current_expenses.add(expense)
          break
        else
          puts "Please enter a valid number."
        end
      end
      
    when "2" then puts(current_expenses.list)
    when "3" then puts(current_expenses.summary)
    when "4"
      puts "Exiting application."
      break
    else
      puts "Please make a valid selection."
    end
  end
end

main()