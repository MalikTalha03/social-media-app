FactoryBot.define do
  factory :comment do
    body { 'This is a comment' }
    user

    # Use a transient attribute to pass the correct post
    transient do
      text_post { nil }
    end

    after(:build) do |comment, evaluator|
      if evaluator.text_post
        comment.post = evaluator.text_post.post
      elsif !comment.post
        text_post = create(:text_post)
        comment.post = text_post.post
      end
    end
  end
end
