FactoryBot.define do
  factory :like do
    user

    # Use a transient attribute to pass the correct post
    transient do
      text_post { nil }
    end

    after(:build) do |like, evaluator|
      if evaluator.text_post
        like.post = evaluator.text_post.post
      elsif !like.post
        text_post = create(:text_post)
        like.post = text_post.post
      end
    end
  end
end
