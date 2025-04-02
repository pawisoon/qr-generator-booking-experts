class MakeUserIdNullableInQrCodes < ActiveRecord::Migration[8.0]
  def change
    change_column_null :qr_codes, :user_id, true
  end
end
