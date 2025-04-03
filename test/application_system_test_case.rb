require "test_helper"

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome

  def log_in_as(user, password: "secret")
    visit login_path
    fill_in "Name", with: user.name
    fill_in "Password", with: password
    click_button "Login"
    assert_text "Welcome", wait: 5
  end
end
