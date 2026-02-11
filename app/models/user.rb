class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_one_attached :avatar
  validates :username, presence: true, uniqueness: true, length: { minimum: 3, maximum: 20 }
  validates :bio, length: { maximum: 500 }

  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :liked_posts, through: :likes, source: :post

  has_many :sent_follow_requests, class_name: "FollowRequest", foreign_key: :requester_id, dependent: :destroy
  has_many :received_follow_requests, class_name: "FollowRequest", foreign_key: :receiver_id, dependent: :destroy

  has_many :followees, through: :sent_follow_requests, source: :receiver
  has_many :followers, through: :received_follow_requests, source: :requester

  # Send welcome email after user is created
  after_create :send_welcome_email

  def following?(other_user)
    sent_follow_requests.accepted.exists?(receiver_id: other_user.id)
  end

  def follow_request_sent?(other_user)
    sent_follow_requests.pending.exists?(receiver_id: other_user.id)
  end

  def liked?(post)
    likes.exists?(post_id: post.id)
  end

  def followers
    User.joins(:sent_follow_requests).where(follow_requests: { receiver_id: id, status: :accepted })
  end

  def following
    User.joins(:received_follow_requests).where(follow_requests: { requester_id: id, status: :accepted })
  end

  def feed
    Post.where(user_id: following.select(:id).or(User.where(id: id))).order(created_at: :desc)
  end

  private

  def send_welcome_email
    UserMailer.welcome_email(self).deliver_later
  end
end
