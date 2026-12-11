require_relative "test_helper"

class LedgerTest < Minitest::Test
  def test_empty_ledger
    assert_equal(BigDecimal("0"), ExpenseTracker::Ledger.new([]).total)
    assert_instance_of(BigDecimal, ExpenseTracker::Ledger.new([]).total)
  end

  def test_total_with_expenses
    e_one = ExpenseTracker::Expense.new(BigDecimal("5.50"), "food", "lunch")
    e_two = ExpenseTracker::Expense.new(BigDecimal("20"), "food", "dinner")
    e_three = ExpenseTracker::Expense.new(BigDecimal("10"), "shopping", "toy")

    assert_equal(BigDecimal("35.5"), ExpenseTracker::Ledger.new([e_one, e_two, e_three]).total)
  end

  def test_total_by_category
    e_one = ExpenseTracker::Expense.new(BigDecimal("5.50"), "food", "lunch")
    e_two = ExpenseTracker::Expense.new(BigDecimal("20"), "food", "dinner")
    e_three = ExpenseTracker::Expense.new(BigDecimal("10"), "shopping", "toy")

    assert_equal({ "food" => BigDecimal("25.5"), "shopping" => BigDecimal("10") },
                 ExpenseTracker::Ledger.new([e_one, e_two, e_three]).total_by_category)
  end
end
