require_relative "test_helper"

class ExpenseTest < Minitest::Test
  def build_expense(amount: BigDecimal("5"), category: "food", description: "lunch", date: Date.today)
    ExpenseTracker::Expense.new(amount, category, description, date)
  end

  def test_valid_expense_integrity
    test_expense = build_expense(date: Date.iso8601("2026-12-07"))
    assert_equal([BigDecimal("5"), "food", "lunch", Date.iso8601("2026-12-07")],
                 [test_expense.amount, test_expense.category, test_expense.description, test_expense.date])
  end

  def test_default_date
    test_expense = build_expense()
    assert_equal(Date.today, test_expense.date)
  end

  def test_zero_amount
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(amount: BigDecimal("0")) }
  end

  def test_negative_amount
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(amount: BigDecimal("-5")) }
  end

  def test_infinity_amount
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(amount: BigDecimal("Infinity")) }
  end

  def test_nil_amount
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(amount: nil) }
  end

  def test_blank_category
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(category: "") }
  end

  def test_nil_category
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(category: nil) }
  end

  def test_whitespace_category
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(category: "   ") }
  end

  def test_blank_description
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(description: "") }
  end

  def test_invalid_date
    assert_raises(ExpenseTracker::InvalidExpenseError) { build_expense(date: "fakedate") }
  end

  def test_roundtrip
    test_expense = build_expense()
    test_expense_changed = test_expense.to_h
    test_expense_changed = ExpenseTracker::Expense.from_h(test_expense_changed)
    assert_equal([test_expense.amount, test_expense.category, test_expense.description, test_expense.date],
                 [test_expense_changed.amount, test_expense_changed.category, test_expense_changed.description,
                  test_expense_changed.date])
  end
end
