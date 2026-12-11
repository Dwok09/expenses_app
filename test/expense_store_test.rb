require "tmpdir"
require "bigdecimal"
require_relative "test_helper"

class ExpesneStoreTest < Minitest::Test
  def build_expense_list
    [ExpenseTracker::Expense.new(BigDecimal("15"), "food", "lunch", Date.iso8601("2026-12-07")),
     ExpenseTracker::Expense.new(BigDecimal("25.6"), "food", "dinner"),
     ExpenseTracker::Expense.new(BigDecimal("11"), "shopping", "toy")]
  end

  def setup
    @temp_dir = Dir.mktmpdir
  end

  def teardown
    FileUtils.rm_rf(@temp_dir)
  end

  def test_load_file_doesnt_exist
    assert_equal([], ExpenseTracker::ExpenseStore.new("#{@temp_dir}/test_expenses.json").load)
  end

  def test_save_then_load
    expense_store = ExpenseTracker::ExpenseStore.new("#{@temp_dir}/test_expenses.json")
    expenses = build_expense_list
    expense_store.save(expenses)
    after_load = expense_store.load
    assert_equal(expenses.count, after_load.count)
    assert_equal([expenses[0].amount, expenses[0].category, expenses[0].description, expenses[0].date],
                 [after_load[0].amount, after_load[0].category, after_load[0].description, after_load[0].date])
  end

  def test_save_creates_missing
    test_path = "#{@temp_dir}/dir/no/exist/test_expenses.json"
    expense_store = ExpenseTracker::ExpenseStore.new(test_path)
    expense_store.save([])
    assert_equal(true, File.file?(test_path))
  end

  def test_bad_json
    path = "#{@temp_dir}/test_expenses.json"
    File.write(path, "{[]")
    assert_raises(ExpenseTracker::StorageError) { ExpenseTracker::ExpenseStore.new(path).load }
  end

  def test_bad_value
    records = [{ amount: "abc", category: "food", description: "lunch", date: "2026-12-07" }]
    File.write("#{@temp_dir}/test_expenses.json", JSON.generate(records))
    assert_raises(ExpenseTracker::StorageError) { ExpenseTracker::ExpenseStore.new("#{@temp_dir}/test_expenses.json").load }
  end
end
