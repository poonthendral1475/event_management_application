# db/seeds.rb
require 'faker'

puts "Seeding users..."

10.times do
  User.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email
  )
end

puts "Seeding complete!"

puts "Seeding users..."

10.times do
  User.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email
  )
end

puts "Seeding users complete!"

puts "Seeding categories..."

categories = ["Music", "Tech", "Art", "Sports", "Education"].map do |cat|
  Category.find_or_create_by!(name: cat)
end

puts "Seeding categories complete!"

puts "Seeding events with tags..."

tags = Tag.all.to_a
users = User.all.to_a

5.times do
  event = Event.create!(
    title: Faker::Lorem.sentence(word_count: 3),
    description: Faker::Lorem.paragraph(sentence_count: 2),
    scheduled_at: Faker::Time.forward(days: rand(1..30), period: :evening),
    user: users.sample,
    category: categories.sample
  )

  # Assign 1 to 3 random tags
  event.tags << tags.sample(rand(1..3))
end

puts "Seeding events with tags complete!"
