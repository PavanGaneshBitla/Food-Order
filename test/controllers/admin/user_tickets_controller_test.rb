require "test_helper"

class Admin::UserTicketsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_user_tickets_index_url
    assert_response :success
  end
end
