require 'rails_helper'

RSpec.describe Like, type: :model do
  # Test associations
  describe 'associations' do
    it { should belong_to(:user) }
    it { should belong_to(:post) }
  end

  # Test validations
  describe 'validations' do
    let(:user) { create(:user) }
    let(:text_post) { create(:text_post) }
    
    it 'validates uniqueness of user scoped to post' do
      create(:like, user: user, text_post: text_post)
      duplicate_like = build(:like, user: user, text_post: text_post)
      
      expect(duplicate_like).not_to be_valid
      expect(duplicate_like.errors[:user_id]).to include('has already been taken')
    end
  end

  # Test that a user can't like the same post twice
  describe 'uniqueness constraint' do
    let(:user) { create(:user) }
    let(:text_post) { create(:text_post) }

    before do
      create(:like, user: user, text_post: text_post)
    end

    it 'prevents duplicate likes from the same user on the same post' do
      duplicate_like = build(:like, user: user, text_post: text_post)
      expect(duplicate_like).not_to be_valid
      expect(duplicate_like.errors[:user_id]).to include('has already been taken')
    end
  end
end
