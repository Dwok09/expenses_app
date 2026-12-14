require_relative "test_helper"
require "stringio"
require "bigdecimal"

class Clitest < Minitest::Test
  def setup
    @temp_dir = Dir.mktmpdir
    @json_file = "#{@temp_dir}/test.json"
  end

  def teardown
    FileUtils.rm_rf(@temp_dir)
  end

  def run_cli(*lines)
    input = StringIO.new("#{lines.join("\n")}\n")
    output = StringIO.new
    ExpenseTracker::Cli.new(@json_file, input: input, output: output).run
    output.string
  end

  def test_valid_add
    output = run_cli("1", "5", "lunch", "food")
    assert_includes(output,
                    "1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit\nEnter the amount: \nEnter the description: \nEnter the category: \n1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit\n")
    store = ExpenseTracker::ExpenseStore.new(@json_file)
    test_obj = store.load[0]
    assert_equal([test_obj.amount, test_obj.category, test_obj.description, test_obj.date.is_a?(Date)],
                 [BigDecimal("5"), "food", "lunch", true])
  end

  def test_bad_amount_into_valid
    output = run_cli("abc", "1", "5", "lunch", "food")
    assert_includes(output,
                    "1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit\nPlease make a valid selection.\n1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit\nEnter the amount: \nEnter the description: \nEnter the category: \n1. Add expense\n2. List expenses\n3. View total\n4. View total by category\n5. Quit\n")
    store = ExpenseTracker::ExpenseStore.new(@json_file)
    test_obj = store.load[0]
    assert_equal([BigDecimal("5"), "food", "lunch", true],
                 [test_obj.amount, test_obj.category, test_obj.description, test_obj.date.is_a?(Date)])
  end
end
