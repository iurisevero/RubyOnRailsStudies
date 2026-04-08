require "test_helper"

class CreateNewArticleTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create(
      username: "user",
      email: "user@email.com",
      password: "password",
      admin: false
    )
    sign_in_as(@user, "password")
  end

  test "create new article" do
    get "/articles/new"
    assert_response :success

    article_title = "Test article"

    assert_difference "Article.count", 1 do
      post articles_url, params: { article: {
        title: article_title, description: "Some description", category_ids: []
      } }
      assert_response :redirect
    end
    follow_redirect!
    assert_response :success
    assert_match article_title, response.body
  end

  test "create article fail" do
    get "/articles/new"
    assert_response :success
    assert_no_difference "Article.count", 1 do
      post articles_url, params: { article: {
        title: "", description: "Some description", category_ids: []
      } }
      assert_response :unprocessable_entity
    end
    assert_match "errors", response.body
    assert_select "div.alert"
    assert_select "h4.alert-heading"
  end
end
