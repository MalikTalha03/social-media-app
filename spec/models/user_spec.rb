require 'rails_helper'

RSpec.describe User, type: :model do
  # Test associations
  describe 'associations' do
    it { should have_many(:posts).dependent(:destroy) }
    it { should have_many(:comments).dependent(:destroy) }
    it { should have_many(:likes).dependent(:destroy) }
    it { should have_many(:liked_posts).through(:likes).source(:post) }

    # Follow request associations
    it { should have_many(:sent_follow_requests).class_name('FollowRequest').with_foreign_key(:requester_id).dependent(:destroy) }
    it { should have_many(:received_follow_requests).class_name('FollowRequest').with_foreign_key(:receiver_id).dependent(:destroy) }

    # Followers and followees
    it { should have_many(:followers).through(:received_follow_requests).source(:requester) }
    it { should have_many(:followees).through(:sent_follow_requests).source(:receiver) }

    # Avatar attachment
    it { should have_one_attached(:avatar) }
  end

  # Test validations
  describe 'validations' do
    subject { build(:user) }

    it { should validate_presence_of(:username) }
    it { should validate_uniqueness_of(:username) }
    it { should validate_length_of(:username).is_at_least(3).is_at_most(20) }
    it { should validate_length_of(:bio).is_at_most(500) }
  end

  # Test instance methods
  describe '#following?' do
    let(:user) { create(:user) }
    let(:other_user) { create(:user) }

    context 'when user is following another user' do
      before do
        create(:follow_request, requester: user, receiver: other_user, status: :accepted)
      end

      it 'returns true' do
        expect(user.following?(other_user)).to be true
      end
    end

    context 'when user is not following another user' do
      it 'returns false' do
        expect(user.following?(other_user)).to be false
      end
    end

    context 'when follow request is pending' do
      before do
        create(:follow_request, requester: user, receiver: other_user, status: :pending)
      end

      it 'returns false' do
        expect(user.following?(other_user)).to be false
      end
    end
  end

  describe '#follow_request_sent?' do
    let(:user) { create(:user) }
    let(:other_user) { create(:user) }

    context 'when follow request is sent and pending' do
      before do
        create(:follow_request, requester: user, receiver: other_user, status: :pending)
      end

      it 'returns true' do
        expect(user.follow_request_sent?(other_user)).to be true
      end
    end

    context 'when no follow request is sent' do
      it 'returns false' do
        expect(user.follow_request_sent?(other_user)).to be false
      end
    end

    context 'when follow request is accepted' do
      before do
        create(:follow_request, requester: user, receiver: other_user, status: :accepted)
      end

      it 'returns false' do
        expect(user.follow_request_sent?(other_user)).to be false
      end
    end
  end

  describe '#liked?' do
    let(:user) { create(:user) }
    let(:text_post) { create(:text_post) }

    context 'when user liked the post' do
      before do
        create(:like, user: user, text_post: text_post)
      end

      it 'returns true' do
        expect(user.liked?(text_post.post)).to be true
      end
    end

    context 'when user has not liked the post' do
      it 'returns false' do
        expect(user.liked?(text_post.post)).to be false
      end
    end
  end
end
