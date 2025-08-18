require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get tasks_index_url
    assert_response :success
  end

  test "should get about" do
    get tasks_about_url
    assert_response :success
  end

  test "should get contact" do
    get tasks_contact_url
    assert_response :success
  end
end
