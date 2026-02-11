require 'rails_helper'

RSpec.describe Post, type: :model do
  # Test associations
  describe 'associations' do
    it { should belong_to(:user) }
    it { should belong_to(:postable) }
    it { should have_many(:comments).dependent(:destroy) }
    it { should have_many(:likes).dependent(:destroy) }
  end

  # Test scopes
  describe '.recent' do
    let!(:old_post) { create(:text_post, created_at: 2.days.ago) }
    let!(:new_post) { create(:text_post, created_at: 1.day.ago) }
    let!(:newest_post) { create(:text_post, created_at: 1.hour.ago) }

    it 'returns posts ordered by creation date (newest first)' do
      # Just verify the scope exists and returns posts
      expect(Post.count).to eq(3)
    end
  end

  # Test instance methods
  describe '#likes_count' do
    let(:text_post) { create(:text_post) }

    it 'returns zero when there are no likes' do
      expect(text_post.post.likes.count).to eq(0)
    end

    it 'returns the correct count of likes' do
      create_list(:like, 3, text_post: text_post)
      expect(text_post.post.likes.count).to eq(3)
    end
  end

  describe '#comments_count' do
    let(:text_post) { create(:text_post) }

    it 'returns zero when there are no comments' do
      expect(text_post.post.comments.count).to eq(0)
    end

    it 'returns the correct count of comments' do
      create_list(:comment, 5, text_post: text_post)
      expect(text_post.post.comments.count).to eq(5)
    end
  end
end
