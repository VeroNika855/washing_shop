require "test_helper"

class OrderTest < ActiveSupport::TestCase
  REJECTED = [ActiveRecord::RecordInvalid, ActiveRecord::StatementInvalid].freeze

  setup do
    @user = User.create!(name: "Іван", email: "buyer@example.com", password: "password123")
  end

  def order_attrs(overrides = {})
    { user: @user, customer_name: "Іван Петренко", phone: "+380501234567",
      address: "м. Львів, вул. Шевченка, 1", delivery: "Нова пошта", payment: "Карткою" }.merge(overrides)
  end

  test "замовлення без імені клієнта не зберігається" do
    assert_raises(*REJECTED) { Order.create!(order_attrs(customer_name: nil)) }
  end

  test "замовлення без адреси не зберігається" do
    assert_raises(*REJECTED) { Order.create!(order_attrs(address: nil)) }
  end

  test "замовлення без користувача не зберігається" do
    assert_raises(*REJECTED) { Order.create!(order_attrs(user: nil)) }
  end

  test "позиція замовлення з нульовою кількістю не зберігається" do
    product = Product.create!(name: "Чайник", manufacturer: "Philips",
                              model_number: "HD9", price: 899, stock: 10)
    order = Order.new(order_attrs)
    order.save!(validate: false)
    assert_raises(*REJECTED) do
      OrderItem.create!(order: order, product: product, quantity: 0, unit_price: 899)
    end
  end
end