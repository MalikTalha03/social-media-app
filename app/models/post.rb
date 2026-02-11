class Post < ApplicationRecord
  belongs_to :user
  belongs_to :postable, polymorphic: true

  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy

  validates :postable_id, presence: true
  validates :postable_type, presence: true

  def liked_by?(user)
    likes.exists?(user_id: user.id)
  end
end
