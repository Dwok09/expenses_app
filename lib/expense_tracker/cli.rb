module ExpenseTracker
  class Cli
    def initialize(path, logger, input: $stdin, output: $stdout)
      @store = ExpenseStore.new(path)
      @ledger = Ledger.new(@store.load)
      @logger = logger
      @input = input
      @output = output
    end

    def run
      loop do
        @output.puts "1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit"
        choice = @input.gets
        break if choice.nil?

        choice = menu_selection(choice.chomp)

        break if choice == :quit
      end
    end

    def menu_selection(choice)
      case choice
      when "1" then add()
      when "2" then list()
      when "3" then total()
      when "4" then total_by_cat()
      when "5" then @output.puts "Exiting Application."
                    :quit
      else
        @output.puts "Please make a valid selection."
      end
    end

    private

    def add
      amount = amount_to_add()
      props = cat_and_desc()
      expense = Expense.new(amount, props[0], props[1])
      @ledger.add(expense)
      begin
        @store.save(@ledger.expenses)
        @logger.add(Logger::INFO, "Expense added: " + expense.to_s)
      rescue StorageError => e
        @output.puts e.message
        @logger.add(Logger::ERROR, "Expense add failed: " + e.message)
      end
    rescue InvalidExpenseError => e
      @output.puts e.message
    end

    def list
      @output.puts(@ledger.expenses)
    end

    def total
      @output.puts(Money.format(@ledger.total))
    end

    def total_by_cat
      @ledger.total_by_category.each do |k, v|
        @output.puts "Category: #{format('%-10s', k)} Total: #{Money.format(v)}\n"
      end
    end

    def amount_to_add
      loop do
        @output.puts("Enter the amount: ")
        amount = @input.gets.chomp
        amount = Money.parse(amount)
        return amount if valid_amount?(amount)
      end
    end

    def valid_amount?(amount)
      unless amount&.positive?
        @output.puts "Number must be valid and positive"
        return false
      end
      true
    end

    def cat_and_desc
      @output.puts "Enter the description: "
      desc = @input.gets.chomp
      @output.puts "Enter the category: "
      cat = @input.gets.chomp.downcase
      [cat, desc]
    end
  end
end
