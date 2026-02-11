# Social Media App

A full-featured social media application built with Ruby on Rails, featuring user authentication, posts with images and text, likes, comments, and a follower system.

## Features

### Core Features
- ✅ **User Authentication** - Sign up, sign in, and sign out using Devise
- ✅ **User Profiles** - Customizable profiles with avatar upload and bio
- ✅ **Posts** - Create text or image posts using polymorphic associations
- ✅ **Social Interactions** - Like and comment on posts
- ✅ **Follow System** - Send and receive follow requests
- ✅ **Feed** - View posts from yourself and users you follow
- ✅ **User Discovery** - Browse all users and send follow requests
- ✅ **Welcome Emails** - Automated welcome email on signup (Letter Opener in development)
- ✅ **Responsive Design** - Mobile-friendly interface

### Technical Features
- PostgreSQL database
- Active Storage for image uploads
- Polymorphic associations for flexible post types
- Background job processing for email delivery
- Modern, clean UI with custom CSS

## Screenshots

### Feed
View posts from users you follow with likes, comments, and interactions.

### User Profiles
See user information, posts, followers, and following counts.

### Discover People
Browse all users and manage follow requests.

## Setup Instructions

### Prerequisites
- Ruby 3.4.0 (or compatible version)
- PostgreSQL
- Bundler

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd social-media-app
```

2. Install dependencies
```bash
bundle install
```

3. Setup the database
```bash
rails db:create
rails db:migrate
rails db:seed  # Optional: Add sample data
```

4. Start the Rails server
```bash
rails server
```

5. Visit http://localhost:3000 in your browser

### Testing Emails in Development

This app uses Letter Opener to preview emails in development. When a new user signs up, a welcome email will automatically open in your browser instead of being sent.

## Usage

### Getting Started
1. Sign up for a new account at `/users/sign_up`
2. Complete your profile with an avatar and bio
3. Discover other users in the "People" section
4. Send follow requests to users you want to follow
5. Create your first post (text or image)
6. Like and comment on posts from users you follow

### Creating Posts
- Click "Create New Post" from your feed
- Choose between text or image post
- For text posts: Write your message
- For image posts: Upload an image (JPEG, PNG, WEBP supported)
- Click "Create Post" to share

### Managing Connections
- **Follow Users**: Click "Follow" on any user's profile or from the People page
- **Accept/Reject Requests**: Manage pending follow requests from the People page
- **Unfollow**: Click "Unfollow" on a user's profile to stop following them

## Project Structure

```
app/
├── controllers/     # Request handling and business logic
├── models/          # Data models and associations  
├── views/           # HTML templates
├── mailers/         # Email templates and logic
├── javascript/      # Frontend JavaScript
└── assets/          # CSS and images

config/
├── routes.rb        # URL routing
└── environments/    # Environment-specific settings

db/
├── migrate/         # Database migrations
└── seeds.rb         # Sample data
```

## Technologies Used

- **Ruby on Rails 8.1** - Web framework
- **PostgreSQL** - Database
- **Devise** - Authentication
- **Active Storage** - File uploads  
- **Letter Opener** - Email preview in development
- **Solid Queue** - Background jobs
- **Turbo & Stimulus** - Modern frontend framework

## Database Schema

### Key Models
- **User** - Authentication and profile information
- **Post** - Polymorphic post container
- **TextPost** - Text-based posts
- **ImagePost** - Image-based posts
- **Comment** - Comments on posts
- **Like** - Likes on posts
- **FollowRequest** - Follow relationships between users

### Associations
- User has many posts, comments, and likes
- User has many sent/received follow requests
- Post belongs to user and polymorphic postable (TextPost or ImagePost)
- Comments and Likes belong to both user and post

## Future Enhancements

- [ ] Real-time notifications
- [ ] Direct messaging
- [ ] Post sharing/reposting
- [ ] Hashtags and search
- [ ] Email provider for production emails
- [ ] Deploy to cloud hosting
- [ ] Video post support
- [ ] Story feature
- [ ] Advanced privacy settings

## Contributing

This is a learning project following The Odin Project curriculum. Feel free to fork and modify for your own learning!

## License

This project is open source and available under the MIT License.

## Acknowledgments

Built as part of [The Odin Project](https://www.theodinproject.com/) Ruby on Rails curriculum.


* Deployment instructions

* ...
