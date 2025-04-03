require "application_system_test_case"

class QrCodesTest < ApplicationSystemTestCase
  setup do
    @user = users(:one)
    log_in_as @user

    @qr_code = QrCode.create!(name: "Test QR", data: "Hello World", user: @user)
  end

  test "visiting the index" do
    visit qr_codes_url
    assert_selector "h1", text: "QR Codes"
  end

  test "should create qr code" do
    visit qr_codes_url
    click_on "New QR Code", match: :first

    fill_in "Name", with: "New QR"
    fill_in "Data", with: "https://example.com"
    click_on "Create Qr code"

    assert_text "Qr code was successfully created"
    click_on "Back"
  end

  test "should update Qr code" do
    visit qr_code_url(@qr_code)
    click_on "Edit this QR Code"

    fill_in "Name", with: "Updated QR"
    fill_in "Data", with: "Updated Data"
    click_on "Update Qr code"

    assert_text "Qr code was successfully updated"
    click_on "Back to QR Codes"
  end

  test "should destroy Qr code" do
    visit qr_code_url(@qr_code)
    click_on "Destroy this QR Code"

    assert_text "Qr code was successfully destroyed"
  end
end
