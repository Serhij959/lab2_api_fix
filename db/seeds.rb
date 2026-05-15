Post.destroy_all
Author.destroy_all

10.times do
  author = Author.create!(
    name: Faker::Name.name
  )

  3.times do
    Post.create!(
      title: Faker::Book.title,
      body: Faker::Lorem.paragraph,
      author: author
    )
  end
end

AdminUser.create!(
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password"
) if Rails.env.development?