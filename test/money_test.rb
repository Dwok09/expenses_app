require_relative "test_helper"
require "bigdecimal"

class MoneyTest < Minitest::Test
  def test_money_parse
    assert_equal(BigDecimal("12.55"), ExpenseTracker::Money.parse("12.55"))
  end

  def test_money_parse_round
    assert_equal(BigDecimal("12.35"), ExpenseTracker::Money.parse("12.345"))
  end

  def test_money_parse_bad_input_abc
    assert_nil(ExpenseTracker::Money.parse("abc"))
  end

  def test_money_parse_bad_input_blank
    assert_nil(ExpenseTracker::Money.parse(""))
  end

  def test_money_format
    assert_equal("$12.50", ExpenseTracker::Money.format(BigDecimal("12.5")))
  end
end
