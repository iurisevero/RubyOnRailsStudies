require "test_helper"

class SignUpTest < ActionDispatch::IntegrationTest
  test "sign up" do
    get "/signup"
    assert_response :success
    assert_difference "User.count", 1 do
      post users_url, params: { user: { username: "John", email: "john@email.com", password: "password" } }
      assert_response :redirect
    end
    follow_redirect!
    assert_response :success
    assert_match "profile", response.body
  end

  test "sign up fail" do
    get "/signup"
    assert_response :success
    assert_no_difference "User.count", 1 do
      post users_url, params: { user: { username: " ", email: "john@email.com", password: "password" } }
      assert_response :unprocessable_entity
    end
    assert_match "errors", response.body
    assert_select "div.alert"
    assert_select "h4.alert-heading"
  end

  test "login" do
    User.create(username: "John", email: "john@email.com", password: "password")

    get "/login"
    assert_response :success
    post login_url, params: { session: { email: "john@email.com", password: "password" } }
    assert_response :redirect
    follow_redirect!
    assert_match "profile", response.body
  end

  test "login fail" do
    User.create(username: "John", email: "john@email.com", password: "password")

    get "/login"
    assert_response :success
    post login_url, params: { session: { email: "john@email.com", password: "passwrd" } }
    assert_response :unprocessable_entity
    assert_select "div.alert"
    assert_select "div.alert-danger"
  end
end
