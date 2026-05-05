require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "product without title is invalid" do
    product = Product.new(price: 9.99, creator: creators(:anna))
    assert_not product.valid?
  end

  test "product with negative price is invalid" do
    product = Product.new(title: "Kurs", price: -1, creator: creators(:anna))
    assert_not product.valid?
  end
end