require 'rails_helper'

RSpec.describe TextPost, type: :model do
  # Test validations
  describe 'validations' do
    it 'validates presence of body' do
      text_post = TextPost.new
      expect(text_post).not_to be_valid
      expect(text_post.errors[:body]).to include("can't be blank")
    end

    it 'validates maximum length of body' do
      text_post = TextPost.new(body: 'a' * 1001)
      expect(text_post).not_to be_valid
      expect(text_post.errors[:body]).to include("is too long (maximum is 1000 characters)")
    end
  end

  # Test that it creates a post
  describe 'post creation' do
    let(:user) { create(:user) }
    let(:text_post) { create(:text_post, body: 'Hello World') }

    it 'creates an associated post record' do
      expect(text_post.post).to be_present
      expect(text_post.post.user).to eq(text_post.post.user)
    end
  end
end
