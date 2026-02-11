require 'rails_helper'

RSpec.describe FollowRequest, type: :model do
  # Test associations
  describe 'associations' do
    it { should belong_to(:requester).class_name('User') }
    it { should belong_to(:receiver).class_name('User') }
  end

  # Test validations
  describe 'validations' do
    subject { build(:follow_request) }

    it 'validates uniqueness of requester and receiver combination' do
      user1 = create(:user)
      user2 = create(:user)
      create(:follow_request, requester: user1, receiver: user2)

      duplicate = build(:follow_request, requester: user1, receiver: user2)
      expect(duplicate).not_to be_valid
    end

    it 'prevents a user from following themselves' do
      user = create(:user)
      follow_request = build(:follow_request, requester: user, receiver: user)

      expect(follow_request).not_to be_valid
      expect(follow_request.errors[:base]).to include("You cannot follow yourself")
    end
  end

  # Test enum
  describe 'status enum' do
    it { should define_enum_for(:status).with_values(pending: 0, accepted: 1, rejected: 2) }
  end

  # Test scopes
  describe 'scopes' do
    let(:user1) { create(:user) }
    let(:user2) { create(:user) }
    let(:user3) { create(:user) }

    let!(:pending_request) { create(:follow_request, requester: user1, receiver: user2, status: :pending) }
    let!(:accepted_request) { create(:follow_request, requester: user1, receiver: user3, status: :accepted) }
    let!(:rejected_request) { create(:follow_request, requester: user2, receiver: user3, status: :rejected) }

    it 'filters pending requests' do
      expect(FollowRequest.pending).to include(pending_request)
      expect(FollowRequest.pending).not_to include(accepted_request, rejected_request)
    end

    it 'filters accepted requests' do
      expect(FollowRequest.accepted).to include(accepted_request)
      expect(FollowRequest.accepted).not_to include(pending_request, rejected_request)
    end

    it 'filters rejected requests' do
      expect(FollowRequest.rejected).to include(rejected_request)
      expect(FollowRequest.rejected).not_to include(pending_request, accepted_request)
    end
  end
end
