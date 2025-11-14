# test/services/products/notify_back_in_stock_service_test.rb
require "test_helper"

class Products::NotifyBackInStockServiceTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper

  test "enqueues one email per subscriber" do
    product = products(:tshirt)       # viene de test/fixtures/products.yml
    assert_equal 10, product.inventory_count

    # Limpiamos jobs previos, por si acaso
    clear_enqueued_jobs

    assert_enqueued_jobs 1 do
      Products::NotifyBackInStockService.new(product).call
    end
  end
end
