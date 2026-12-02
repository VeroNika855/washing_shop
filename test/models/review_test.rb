require "test_helper"

class ReviewTest < ActiveSupport::TestCase
  REJECTED = [ActiveRecord::RecordInvalid, ActiveRecord::StatementInvalid].freeze

  setup do
    @user = User.create!(name: "Іван", email: "reviewer@example.com", password: "password123")
    @product = Product.create!(name: "Мікрохвильова піч", manufacturer: "Samsung",
                               model_number: "MS23", price: 3500, stock: 3)
  end

  test "відгук з оцінкою і текстом зберігається" do
    assert_difference("Review.count", 1) do
      Review.create!(user: @user, product: @product, rating: 5, body: "Чудовий товар")
    end
  end

  test "відгук без товару не зберігається" do
    assert_raises(*REJECTED) do
      Review.create!(user: @user, rating: 5, body: "Без товару")
    end
  end

  test "відгук без користувача не зберігається" do
    assert_raises(*REJECTED) do
      Review.create!(product: @product, rating: 5, body: "Без автора")
    end
  end
end