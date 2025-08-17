# Clear existing data
User.destroy_all
Post.destroy_all

# Create a main user
main_user = User.create!(
  name: "Main User",
  email: "main@example.com",
  password: "password",
  password_confirmation: "password"
)

# Create other users
5.times do
  User.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email,
    password: "password",
    password_confirmation: "password"
  )
end

users = User.all

# Create posts
users.each do |user|
  5.times do
    user.posts.create!(
      content: Faker::Lorem.sentence(word_count: 15)
    )
  end
end

# Create follower relationships
followers = users.sample(3)
followers.each do |follower|
  main_user.follow(follower)
end

puts "Seed data created successfully!"
