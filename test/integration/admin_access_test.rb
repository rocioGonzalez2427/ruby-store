require "test_helper"

class AdminAccessTest < ActionDispatch::IntegrationTest
  test "can access admin dashboard" do
    get "/admin"
    assert_response :success
    assert_select "h1", "Admin Dashboard"
  end
end
