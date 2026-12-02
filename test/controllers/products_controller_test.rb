require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  test "головна сторінка відкривається" do
    get root_url
    assert_response :success
  end

  test "список товарів відкривається" do
    get products_url
    assert_response :success
  end

  test "сторінка товару відкривається" do
    product = Product.create!(name: "Чайник", manufacturer: "Philips",
                              model_number: "HD9350", price: 899, stock: 10)
    get product_url(product)
    assert_response :success
  end
end