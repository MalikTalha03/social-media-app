# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data (optional - comment out if you want to keep existing data)
puts "Clearing existing data..."
Comment.destroy_all
Like.destroy_all
Post.destroy_all
FollowRequest.destroy_all
User.destroy_all

puts "Creating users..."

# Create sample users
users = []

users << User.create!(
  email: 'john@example.com',
  username: 'john_doe',
  password: 'password123',
  password_confirmation: 'password123',
  bio: 'Software developer and tech enthusiast. Love coding and coffee ☕'
)

users << User.create!(
  email: 'jane@example.com',
  username: 'jane_smith',
  password: 'password123',
  password_confirmation: 'password123',
  bio: 'Designer | Traveler | Photography lover 📸'
)

users << User.create!(
  email: 'mike@example.com',
  username: 'mike_wilson',
  password: 'password123',
  password_confirmation: 'password123',
  bio: 'Fitness coach and nutrition expert. Living a healthy lifestyle 💪'
)

users << User.create!(
  email: 'sarah@example.com',
  username: 'sarah_johnson',
  password: 'password123',
  password_confirmation: 'password123',
  bio: 'Marketing professional | Dog mom | Book lover 📚🐕'
)

users << User.create!(
  email: 'alex@example.com',
  username: 'alex_brown',
  password: 'password123',
  password_confirmation: 'password123',
  bio: 'Music producer and DJ. Check out my latest tracks 🎵'
)

users << User.create!(
  email: 'emily@example.com',
  username: 'emily_davis',
  password: 'password123',
  password_confirmation: 'password123',
  bio: 'Food blogger and chef. Sharing delicious recipes daily 🍳'
)

users << User.create!(
  email: 'chris@example.com',
  username: 'chris_taylor',
  password: 'password123',
  password_confirmation: 'password123',
  bio: 'Entrepreneur | Startup founder | Always building something new 🚀'
)

users << User.create!(
  email: 'lisa@example.com',
  username: 'lisa_anderson',
  password: 'password123',
  password_confirmation: 'password123',
  bio: 'Yoga instructor and wellness coach. Find your inner peace 🧘‍♀️'
)

puts "Created #{users.count} users"

puts "Creating follow requests..."

# Create follow relationships (avoiding mutual follows)
follow_relationships = [
  [ users[0], users[1] ], # john follows jane
  [ users[0], users[2] ], # john follows mike
  [ users[0], users[3] ], # john follows sarah
  [ users[1], users[4] ], # jane follows alex
  [ users[1], users[5] ], # jane follows emily
  [ users[2], users[0] ], # mike follows john
  [ users[2], users[3] ], # mike follows sarah
  [ users[3], users[4] ], # sarah follows alex
  [ users[3], users[5] ], # sarah follows emily
  [ users[4], users[6] ], # alex follows chris
  [ users[4], users[7] ], # alex follows lisa
  [ users[5], users[6] ], # emily follows chris
  [ users[5], users[7] ], # emily follows lisa
  [ users[6], users[1] ], # chris follows jane
  [ users[7], users[2] ] # lisa follows mike
]

follow_relationships.each do |requester, receiver|
  FollowRequest.create!(
    requester: requester,
    receiver: receiver,
    status: :accepted
  )
end

# Create some pending follow requests
FollowRequest.create!(requester: users[2], receiver: users[4], status: :pending)
FollowRequest.create!(requester: users[3], receiver: users[6], status: :pending)
FollowRequest.create!(requester: users[7], receiver: users[0], status: :pending)

puts "Created #{FollowRequest.count} follow requests"

puts "Creating posts..."

# Sample text posts
text_posts_data = [
  { user: users[0], body: "Just finished working on a new Rails project. Loving the framework! 🚀" },
  { user: users[0], body: "Coffee and code - the perfect combination for a productive morning ☕💻" },
  { user: users[1], body: "Check out my latest design work! Really proud of how this turned out 🎨" },
  { user: users[1], body: "Traveling to Japan next month. Any recommendations for places to visit?" },
  { user: users[2], body: "Leg day complete! Remember: consistency is key to achieving your fitness goals 💪" },
  { user: users[2], body: "Meal prep Sunday! Preparing healthy meals for the entire week ahead 🥗" },
  { user: users[3], body: "Just launched our new marketing campaign. Excited to see the results! 📈" },
  { user: users[3], body: "My dog Luna just learned a new trick! She's so smart 🐕❤️" },
  { user: users[4], body: "New track dropping this Friday! Can't wait to share it with you all 🎵" },
  { user: users[4], body: "Live DJ set tonight at 8 PM. Who's coming? 🎧" },
  { user: users[5], body: "Recipe of the day: Homemade pasta carbonara. Link in bio! 🍝" },
  { user: users[5], body: "Farmers market haul today. Fresh ingredients for the week 🥕🍅" },
  { user: users[6], body: "Startup life: 90% coffee, 10% sleep, 100% passion 🚀☕" },
  { user: users[6], body: "Just closed our seed round! Thank you to all our investors 🎉" },
  { user: users[7], body: "Morning yoga session complete. Starting the day with positive energy ☀️🧘‍♀️" },
  { user: users[7], body: "Meditation tip: Focus on your breath. Even 5 minutes can make a difference 🧘‍♀️" }
]

text_posts_data.each do |post_data|
  text_post = TextPost.create!(body: post_data[:body])
  Post.create!(
    user: post_data[:user],
    postable: text_post,
    created_at: rand(1..30).days.ago
  )
end

puts "Created #{Post.count} posts"

puts "Creating likes..."

# Create likes (users liking various posts)
posts = Post.all.to_a

users.each do |user|
  # Each user likes 5-10 random posts
  posts.sample(rand(5..10)).each do |post|
    next if post.user == user # Don't like your own posts
    Like.create!(user: user, post: post)
  end
end

puts "Created #{Like.count} likes"

puts "Creating comments..."

# Sample comments
comments_data = [
  "Great post! 👍",
  "Love this!",
  "Thanks for sharing!",
  "This is awesome!",
  "Totally agree with you",
  "Well said!",
  "This made my day 😊",
  "Inspiring!",
  "Can't wait to try this",
  "Amazing work!",
  "This is so cool",
  "Keep it up!",
  "Love your content",
  "This is helpful, thanks!",
  "Interesting perspective",
  "Really enjoying your posts",
  "Looking forward to more",
  "Absolutely love this!",
  "This is exactly what I needed",
  "Great advice!"
]

# Create 2-5 comments on each post from random users
posts.each do |post|
  rand(2..5).times do
    user = users.sample
    next if user == post.user # Sometimes skip commenting on your own posts

    Comment.create!(
      user: user,
      post: post,
      body: comments_data.sample,
      created_at: rand(1..post.created_at.to_i).seconds.ago
    )
  end
end

puts "Created #{Comment.count} comments"

puts "\n" + "="*50
puts "SEED DATA SUMMARY"
puts "="*50
puts "Users: #{User.count}"
puts "Follow Requests: #{FollowRequest.count} (#{FollowRequest.accepted.count} accepted, #{FollowRequest.pending.count} pending)"
puts "Posts: #{Post.count}"
puts "Likes: #{Like.count}"
puts "Comments: #{Comment.count}"
puts "="*50
puts "\nSample login credentials:"
puts "Email: john@example.com"
puts "Password: password123"
puts "\nAll users have the same password: password123"
puts "="*50
