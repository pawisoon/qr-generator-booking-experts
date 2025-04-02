class QrCodesController < ApplicationController
  skip_before_action :authorize
  before_action :set_qr_code, only: %i[ show edit update destroy ]

  # GET /qr_codes or /qr_codes.json
  def index
    if current_user&.admin?
      @qr_codes = QrCode.order(updated_at: :desc).page(params[:page]).per(4)
    elsif current_user
      @qr_codes = QrCode.where(user: current_user).order(updated_at: :desc).page(params[:page]).per(4)
    else
      @qr_codes = QrCode.none.page(params[:page]).per(4)
    end
  end

  # GET /qr_codes/1 or /qr_codes/1.json
  def show
    @qr_code = QrCode.find(params[:id])
  
    if current_user&.admin?
      # Admins see everything
      return
    elsif current_user && @qr_code.user == current_user
      # Owner can view
      return
    elsif current_user.nil? && session[:last_qr_code_id] == @qr_code.id
      # Guest can see only immediately after creating
      return
    else
      redirect_to root_path, alert: "You are not authorized to view this QR code."
    end
  end

  # GET /qr_codes/new
  def new
    @qr_code = QrCode.new
  end

  # GET /qr_codes/1/edit
  def edit
  end

  # POST /qr_codes or /qr_codes.json
  def create
    @qr_code = QrCode.new(qr_code_params)
    @qr_code.user = current_user if current_user
  
    respond_to do |format|
      if @qr_code.save
        session[:last_qr_code_id] = @qr_code.id if current_user.nil?
  
        format.html { redirect_to @qr_code, notice: "Qr code was successfully created." }
        format.json { render :show, status: :created, location: @qr_code }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @qr_code.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /qr_codes/1 or /qr_codes/1.json
  def update
    respond_to do |format|
      if @qr_code.update(qr_code_params)
        format.html { redirect_to @qr_code, notice: "Qr code was successfully updated." }
        format.json { render :show, status: :ok, location: @qr_code }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @qr_code.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /qr_codes/1 or /qr_codes/1.json
  def destroy
    @qr_code.destroy!

    respond_to do |format|
      format.html { redirect_to qr_codes_path, status: :see_other, notice: "Qr code was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_qr_code
      @qr_code = QrCode.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def qr_code_params
      params.expect(qr_code: [ :name, :data, :qrcode ])
    end
end
