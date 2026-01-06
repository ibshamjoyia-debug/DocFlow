require "test_helper"

class Admin::DocumentsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get admin_documents_index_url
    assert_response :success
  end

  test "should get assign_reviewers" do
    get admin_documents_assign_reviewers_url
    assert_response :success
  end

  test "should get update_reviewers" do
    get admin_documents_update_reviewers_url
    assert_response :success
  end
end
