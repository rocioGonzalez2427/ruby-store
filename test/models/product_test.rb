require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "valid with name" do
    assert Product.new(name: "T-Shirt", inventory_count: 0).valid?
  end
end
