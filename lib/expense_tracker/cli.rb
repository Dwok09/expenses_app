module ExpenseTracker
  class Cli
    def initialize(path)
      begin
        @store = ExpenseStore.new("#{__dir__}/#{path}")
        @ledger = Ledger.new(@store.load)
      rescue StorageError => e
        abort(e.message)
      end
    end

    def run()
      loop do
        puts "1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit"
        option = gets.chomp
        case option
        when "1" then add()
        when "2" then list()
        when "3" then total()
        when "4" then toatl_by_cat()
        when "5"
          puts "Exiting application."
          break
        else
          puts "Please make a valid selection."
        end
      end
    end

    private

    def add()
      loop do
        begin
          puts("Enter the amount: ")
          amount = gets.chomp
          amount = Money.parse(amount)
          unless amount && amount.positive?
            puts "Number must be valid and positive"
            next
          end
          puts "Enter the description: "
          desc = gets.chomp
          puts "Enter the category: "
          cat = gets.chomp.downcase
          @ledger.add(Expense.new(amount, cat, desc))
          begin
            @store.save(@ledger.expenses)
          rescue StorageError => e
            puts e.message
          end
          break
        rescue InvalidExpenseError => e
          puts e.message
        end
      end
    end

    def list()
      puts(@ledger.expenses)
    end

    def total()
      puts(Money.format(@ledger.total))
    end

    def total_by_cat()
      @ledger.total_by_category.each do |k, v|
        puts "Category: #{format("%-10s", k)} Total: #{Money.format(v)}\n"
      end
    end
  end
end