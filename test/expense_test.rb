require_relative "test_helper"

class ExpenseTest < Minitest::Test
  def test_valid_expense_integrity
    testExpense = ExpenseTracker::Expense.new(BigDecimal("5.5"), "food", "lunch", Date.iso8601("2026-12-07"))
    assert_equal([BigDecimal("5.5"), "food", "lunch", Date.iso8601("2026-12-07")], [testExpense.amount, testExpense.category, testExpense.description, testExpense.date])
  end

  def test_default_date
    test_expense = ExpenseTracker::Expense.new(BigDecimal("5.5"), "food", "lunch")
    assert_equal(Date.today, test_expense.date)
  end

  def test_zero_amount
    assert_raises(ExpenseTracker::InvalidExpenseError) { ExpenseTracker::Expense.new(BigDecimal("0"), "food", "lunch")}
  end

  def test_negative_amount
    assert_raises(ExpenseTracker::InvalidExpenseError) { ExpenseTracker::Expense.new(BigDecimal("-5"), "food", "lunch")}
  end

  def test_infinity_amount
    assert_raises(ExpenseTracker::InvalidExpenseError) { ExpenseTracker::Expense.new(BigDecimal("Infinity"), "food", "lunch")}
  end

  def test_nil_amount
    assert_raises(ExpenseTracker::InvalidExpenseError) { ExpenseTracker::Expense.new(nil, "food", "lunch")}
  end

  def test_blank_category
    assert_raises(ExpenseTracker::InvalidExpenseError) { ExpenseTracker::Expense.new(BigDecimal("-5"), "", "lunch")}
  end

  def test_nil_category
    assert_raises(ExpenseTracker::InvalidExpenseError) { ExpenseTracker::Expense.new(BigDecimal("-5"), nil, "lunch")}
  end

  def test_blank_description
    assert_raises(ExpenseTracker::InvalidExpenseError) { ExpenseTracker::Expense.new(BigDecimal("-5"), "food", "")}
  end

  def test_invalid_date
    assert_raises(ExpenseTracker::InvalidExpenseError) { ExpenseTracker::Expense.new(BigDecimal("-5"), "food", "lunch", "fakedate")}
  end

  def test_roundtrip
    test_expense = ExpenseTracker::Expense.new(BigDecimal("5.5"), "food", "lunch", Date.iso8601("2026-12-07"))
    test_expense_changed = test_expense.to_h
    test_expense_changed = ExpenseTracker::Expense.from_h(test_expense_changed)
    assert_equal([test_expense.amount, test_expense.category, test_expense.description, test_expense.date], [test_expense_changed.amount, test_expense_changed.category, test_expense_changed.description, test_expense_changed.date])
  end
end