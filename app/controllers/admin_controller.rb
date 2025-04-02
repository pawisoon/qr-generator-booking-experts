class AdminController < ApplicationController
  before_action :authorize
  before_action :require_admin

  def index
    @total_qr_codes = QrCode.count
  end
end
