require "test_helper"

class UserTest < ActiveSupport::TestCase
  # Помилки, які означають "некоректні дані не збереглися":
  # валідація моделі або обмеження бази даних
  REJECTED = [ActiveRecord::RecordInvalid, ActiveRecord::StatementInvalid].freeze

  test "користувач з коректними даними валідний" do
    user = User.new(name: "Іван", email: "ivan@example.com", password: "password123")
    assert user.valid?, user.errors.full_messages.to_sentence
  end

  test "користувач без пароля невалідний" do
    user = User.new(name: "Іван", email: "ivan@example.com", password: nil)
    assert_not user.valid?
  end

  test "email має бути унікальним" do
    User.create!(name: "Іван", email: "dup@example.com", password: "password123")
    assert_raises(*REJECTED) do
      User.create!(name: "Петро", email: "dup@example.com", password: "password123")
    end
  end

  test "автентифікація: правильний і неправильний пароль" do
    user = User.create!(name: "Іван", email: "auth@example.com", password: "password123")
    assert user.authenticate("password123")
    assert_not user.authenticate("wrong-password")
  end
end