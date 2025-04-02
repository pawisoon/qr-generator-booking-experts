# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

QrCode.delete_all
User.delete_all

User.create!(name: 'adminUser', password: 'secret', password_confirmation: 'secret', admin: true)
User.create!(name: 'regularUser', password: 'secret', password_confirmation: 'secret', admin: false)

QrCode.create!(name: 'Test QR Code', data: 'https://example.com/test', user: User.first)
QrCode.create!(name: 'Another QR Code', data: 'https://example.com/another', user: User.first)

QrCode.create!(name: 'google', data: 'https://google.com/', user: User.last)
QrCode.create!(name: 'avocado', data: 'https://www.google.com/search?q=avocado', user: User.last)
QrCode.create!(name: 'apples', data: 'https://www.google.com/search?q=apples', user: User.last)
QrCode.create!(name: 'bananas', data: 'https://www.google.com/search?q=bananas', user: User.last)
QrCode.create!(name: 'pears', data: 'https://www.google.com/search?q=pears', user: User.last)
QrCode.create!(name: 'iphone', data: 'https://www.google.com/search?q=iphone', user: User.last)
QrCode.create!(name: 'google booking expers', data: 'https://www.google.com/search?q=booking+experts', user: User.last)
QrCode.create!(name: 'booking experts main page', data: 'https://www.bookingexperts.com/', user: User.last)
