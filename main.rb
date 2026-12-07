require_relative "lib/ledger"

def main()
  option = ""
  current_expenses = []
  while option != "4"
    puts "1. Add expense\n2. List expenses\n3. Summary\n4. Quit\n"
    option = gets.chomp
    case option
    when "1" then current_expenses.push(add())
    when "2" then list(current_expenses)
    when "3" then summary(current_expenses)
    when "4" then puts "Exiting application."
    else
      puts "Please make a valid selection."
    end
  end
end

main()