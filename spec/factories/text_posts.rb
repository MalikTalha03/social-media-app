FactoryBot.define do
  factory :text_post do
    body { 'This is a text post' }

    after(:build) do |text_post|
      user = create(:user) unless text_post.post&.user
      text_post.post ||= Post.new(user: user, postable: text_post)
    end
  end
end
