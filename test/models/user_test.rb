require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "normalises email address" do
    user = User.create!(email_address: "KKK@gmail.com", password: "pass")

    assert_equal "kkk@gmail.com", user.email_address
  end

  test "rejects duplicate email address" do
    User.create!(email_address: "kk@gmail.com", password: "pass")

    user = User.new(email_address: "kk@gmail.com", password: "pass")
    assert_not user.valid?
    assert user.errors.of_kind?(:email_address, :taken)
  end

  test "reject duplicate email address regardless of case sensitive" do
    User.create!(email_address: "kk@gmail.com", password: "pass")

    user = User.new(email_address: "KK@gmail.com", password: "pass")
    assert_not user.valid?
    assert user.errors.of_kind?(:email_address, :taken)
  end

  test "email address is required" do
    user = User.new(password: "pass")

    assert_not user.valid?
    assert user.errors.of_kind?(:email_address, :blank)
  end

  test "password is required" do
    user = User.new(email_address: "kg@gmail.com")

    assert_not user.valid?
    assert user.errors.of_kind?(:password, :blank)
  end
end
