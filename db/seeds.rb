# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
User.destroy_all
Post.destroy_all
PostEditor.destroy_all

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