# This file should ensure the existence of records required to run the application in every environment.

PostEditor.destroy_all
Post.destroy_all
User.destroy_all

creator = User.create!(
  name: "Mohamed",
  email: "mohamed@test.com"
)

editor = User.create!(
  name: "Ahmed",
  email: "ahmed@test.com"
)

post = Post.create!(
  title: "Rails Associations",
  content: "Lab 4A example",
  creator: creator
)

PostEditor.create!(
  post: post,
  user: editor
)

puts "Seed data created successfully!"