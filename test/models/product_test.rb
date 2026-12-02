require "test_helper"

class ProductTest < ActiveSupport::TestCase
  REJECTED = [ActiveRecord::RecordInvalid, ActiveRecord::StatementInvalid].freeze

  def valid_attrs(overrides = {})
    { name: "Пральна машина WAN24", manufacturer: "Bosch", model_number: "WAN24",
      price: 12_999, stock: 5 }.merge(overrides)
  end

  test "товар з коректними даними зберігається" do
    assert_difference("Product.count", 1) { Product.create!(valid_attrs) }
  end

  test "товар без назви не зберігається" do
    assert_raises(*REJECTED) { Product.create!(valid_attrs(name: nil)) }
  end

  test "товар без виробника не зберігається" do
    assert_raises(*REJECTED) { Product.create!(valid_attrs(manufacturer: nil)) }
  end

  test "товар з від'ємною ціною не зберігається" do
    assert_raises(*REJECTED) { Product.create!(valid_attrs(price: -10)) }
  end

  test "товар з від'ємним залишком не зберігається" do
    assert_raises(*REJECTED) { Product.create!(valid_attrs(stock: -1)) }
  end

  test "пара виробник + номер моделі має бути унікальною" do
    Product.create!(valid_attrs)
    assert_raises(*REJECTED) { Product.create!(valid_attrs(name: "Інша назва")) }
  end
end