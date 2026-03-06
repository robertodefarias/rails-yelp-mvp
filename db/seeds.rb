# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#

puts "Cleaning database..."
Review.destroy_all
Restaurant.destroy_all

puts "Creating restaurants..."

Restaurant.create!(
  name: "Dishoom",
  address: "7 Boundary St, London",
  phone_number: "020 7420 9320",
  category: "chinese"
)

Restaurant.create!(
  name: "Pizza East",
  address: "56A Shoreditch High St, London",
  phone_number: "020 7729 1888",
  category: "italian"
)

Restaurant.create!(
  name: "Sushi Samba",
  address: "110 Bishopsgate, London",
  phone_number: "020 3640 7330",
  category: "japanese"
)

Restaurant.create!(
  name: "Le Petit Chef",
  address: "15 Rue de Paris, Paris",
  phone_number: "01 42 33 44 55",
  category: "french"
)

Restaurant.create!(
  name: "Belgian Beer House",
  address: "Grand Place, Brussels",
  phone_number: "02 123 45 67",
  category: "belgian"
)

puts "Finished! Created #{Restaurant.count} restaurants."
