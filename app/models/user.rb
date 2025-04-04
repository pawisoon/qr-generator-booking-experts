# This is User model class
class User < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  has_secure_password
  has_many :qr_codes, dependent: :destroy
end
