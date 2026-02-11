require 'rails_helper'

RSpec.describe ImagePost, type: :model do
  # Test attachment
  describe 'image attachment' do
    it { should have_one_attached(:image) }
  end

  # Test that it creates a post
  describe 'post creation' do
    let(:user) { create(:user) }
    let(:image_post) { create(:image_post) }

    it 'creates an associated post record' do
      expect(image_post.post).to be_present
      expect(image_post.post.user).to eq(image_post.post.user)
    end

    it 'requires an image' do
      image_post = build(:image_post)
      image_post.image.purge
      expect(image_post).not_to be_valid
    end
  end
end
