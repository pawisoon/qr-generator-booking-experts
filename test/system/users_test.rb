require "application_system_test_case"

class UsersTest < ApplicationSystemTestCase
  setup do
    @user = users(:one) # admin
  end

  test "visiting the index" do
    log_in_as @user
    visit users_url
    assert_selector "h1", text: "User"
  end

  test "should create user" do
    log_in_as @user
    visit users_url
    click_on "New user"

    fill_in "Name", with: "Another User"
    fill_in "Password", with: "password123"
    fill_in "Confirm", with: "password123"
    click_on "Submit"

    assert_text "User Another User was successfully created"
    click_on "User Management"
  end

  test "should update user" do
    log_in_as @user
    visit user_url(@user)
    click_on "Edit this user"

    fill_in "Name", with: "Admin Renamed"
    click_on "Submit"

    assert_text "User Admin Renamed was successfully updated"
    click_on "User Management"
  end

  test "should destroy user" do
    log_in_as @user
    user_to_destroy = User.create!(name: "To Be Deleted", password: "password", password_confirmation: "password")

    visit user_url(user_to_destroy)
    click_button "Destroy this user"

    assert_text "User was successfully destroyed"
  end
end
