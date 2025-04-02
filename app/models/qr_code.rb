class QrCode < ApplicationRecord
    belongs_to :user, optional: true

    validates :name, :data, presence: true
    has_one_attached :qrcode, dependent: :destroy

    before_commit :generate_qrcode, on: :create

  private

  def generate_qrcode

    # Create the QR code object
    qrcode = RQRCode::QRCode.new(data)

    # Create a new PNG object
    png = qrcode.as_png(
      bit_depth: 1,
      border_modules: 4,
      color_mode: ChunkyPNG::COLOR_GRAYSCALE,
      color: "black",
      file: nil,
      fill: "white",
      module_px_size: 6,
      resize_exactly_to: false,
      resize_gte_to: false,
      size: 120,
    )

    # Attach the QR code to the active storage
    self.qrcode.attach(
      io: StringIO.new(png.to_s),
      filename: "qrcode.png",
      content_type: "image/png",
    )
  end
end
