require 'rails_helper'

RSpec.describe Comment, type: :model do
  # Test associations
  describe 'associations' do
    it { should belong_to(:user) }
    it { should belong_to(:post) }
  end

  # Test validations
  describe 'validations' do
    let(:user) { create(:user) }
    let(:text_post) { create(:text_post) }

    it 'validates presence of body' do
      comment = Comment.new(user: user, post: text_post.post)
      expect(comment).not_to be_valid
      expect(comment.errors[:body]).to include("can't be blank")
    end

    it 'validates maximum length of body' do
      comment = Comment.new(
        user: user,
        post: text_post.post,
        body: 'a' * 501
      )
      expect(comment).not_to be_valid
      expect(comment.errors[:body]).to include("is too long (maximum is 500 characters)")
    end
  end

  # Test recent scope
  describe '.recent' do
    let(:text_post) { create(:text_post) }
    let!(:old_comment) { create(:comment, text_post: text_post, created_at: 2.days.ago) }
    let!(:new_comment) { create(:comment, text_post: text_post, created_at: 1.day.ago) }

    it 'returns comments ordered by creation date (oldest first)' do
      expect(Comment.recent).to eq([ old_comment, new_comment ])
    end
  end
end
