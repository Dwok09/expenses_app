module ExpenseTracker
  class Cli
    def initialize(path)
      @store = ExpenseStore.new(path)
      @ledger = Ledger.new(@store.load)
    rescue StorageError => e
      abort(e.message)
    end

    def run
      loop do
        puts "1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit"
        menu_selection(gets.chomp)
      end
    end

    def menu_selection(choice)
      case choice
      when "1" then add()
      when "2" then list()
      when "3" then total()
      when "4" then total_by_cat()
      when "5" then puts "Exiting Application."
                    exit
      else
        puts "Please make a valid selection."
      end
    end

    private

    def add
      amount = amount_to_add()
      props = cat_and_desc()
      @ledger.add(Expense.new(amount, props[0], props[1]))
      begin
        @store.save(@ledger.expenses)
      rescue StorageError => e
        puts e.message
      end
    rescue InvalidExpenseError => e
      puts e.message
    end

    def list
      puts(@ledger.expenses)
    end

    def total
      puts(Money.format(@ledger.total))
    end

    def total_by_cat
      @ledger.total_by_category.each do |k, v|
        puts "Category: #{format('%-10s', k)} Total: #{Money.format(v)}\n"
      end
    end

    def amount_to_add
      loop do
        puts("Enter the amount: ")
        amount = gets.chomp
        amount = Money.parse(amount)
        valid_amount?(amount) ? (return amount) : next
      end
    end

    def valid_amount?(amount)
      unless amount&.positive?
        puts "Number must be valid and positive"
        return false
      end
      true
    end

    def cat_and_desc
      puts "Enter the description: "
      desc = gets.chomp
      puts "Enter the category: "
      cat = gets.chomp.downcase
      [cat, desc]
    end
  end
end
