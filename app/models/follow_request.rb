class FollowRequest < ApplicationRecord
  belongs_to :requester, class_name: "User"
  belongs_to :receiver, class_name: "User"

  enum :status, { pending: 0, accepted: 1, rejected: 2 }

  validates :requester_id, uniqueness: { scope: :receiver_id }
  validate :cannot_follow_self
  validate :cannot_follow_if_already_friends

  private
  def cannot_follow_self
    if requester_id == receiver_id
      errors.add(:base, "You cannot follow yourself")
    end
  end
  def cannot_follow_if_already_friends
    # Check if this exact relationship already exists
    if persisted?
      existing = FollowRequest.where.not(id: id).where(requester_id: requester_id, receiver_id: receiver_id, status: :accepted).exists?
    else
      existing = FollowRequest.where(requester_id: requester_id, receiver_id: receiver_id, status: :accepted).exists?
    end

    if existing
      errors.add(:base, "You are already following this user")
    end
  end
end
