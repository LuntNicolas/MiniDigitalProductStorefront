# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


creator = Creator.create!(name: "Anna Müller", email: "anna@example.com")

Product.create!(title: "Social Media Kurs", price: 49.99, creator: creator)
Product.create!(title: "E-Book: Freelancing", price: 19.99, creator: creator)
Product.create!(title: "1:1 Coaching Session", price: 99.00, creator: creator)