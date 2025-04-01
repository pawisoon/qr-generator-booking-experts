class CreateQrCodes < ActiveRecord::Migration[8.0]
  def change
    create_table :qr_codes do |t|
      t.string :name
      t.text :data
      t.string :image_url

      t.timestamps
    end
  end
end
