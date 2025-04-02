ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    parallelize(workers: :number_of_processors)
    fixtures :all

    # Skip FK validation in fixtures
    def before_setup
      ActiveRecord::Base.connection.disable_referential_integrity do
        super
      end
    end

    def log_in_as(user)
      post login_path, params: { name: user.name, password: 'secret' }
    end
  end
end

class ActionDispatch::IntegrationTest
  def login_as(user)
    if respond_to? :click_on
      visit login_url
      fill_in :name, with: user.name
      fill_in :password, with: "secret"
      click_on "Login"
      find "h1", text: "Welcome", wait: 5  # wait for page switching.
    else
      post login_url, params: { name: user.name, password: "secret" }
    end
  end

  def logout
    if respond_to? :click_on
      click_on "Logout"
    else
      post logout_url, params: { _method: "delete" }
    end
  end

  def setup
    login_as users(:one)
  end
end