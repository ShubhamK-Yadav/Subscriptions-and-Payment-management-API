require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "should create user" do
    assert_difference("User.count", 1) do
       post api_v1_users_url,
       params: { user: { email_address: "kk@gmail.com", password: "pass" } },
       as: :json
    end

    assert_response :success
  end

  test "does not create a user with invalid input" do
    assert_no_difference("User.count", 1) do
      post api_v1_users_url,
      params: { user: { email_address: "kk@gmail.com" } },
      as: :json
    end

    assert_response :unprocessable_content
  end

  test "never returns the password or its digest" do
    post api_v1_users_url,
    params: { user: { email_address: "kk@gmail.com", password: "pass" } },
    as: :json

    body = response.parsed_body
    assert_response :success
    assert_equal [ "email_address", "id" ], body.keys.sort
    assert_not_equal [ "email_address", "password_digest" ], body.keys.sort
  end
end
