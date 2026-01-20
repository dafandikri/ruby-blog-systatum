# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create sample users
user1 = User.find_or_create_by!(email: "john@example.com") do |user|
  user.name = "John Doe"
end

user2 = User.find_or_create_by!(email: "jane@example.com") do |user|
  user.name = "Jane Smith"
end

# Create sample posts
Post.find_or_create_by!(title: "Welcome to Rails") do |post|
  post.body = "This is my first blog post using Ruby on Rails. Rails is a powerful web framework that makes building web applications easy and fun!"
  post.user = user1
end

Post.find_or_create_by!(title: "Understanding MVC") do |post|
  post.body = "MVC stands for Model-View-Controller. It's a design pattern that separates an application into three main components:\n\n1. Model - handles data and business logic\n2. View - handles the display of information\n3. Controller - handles user input and interactions"
  post.user = user2
end

puts "Seed data created successfully!"
puts "Users: #{User.count}"
puts "Posts: #{Post.count}"
