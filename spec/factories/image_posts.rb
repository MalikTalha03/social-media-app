FactoryBot.define do
  factory :image_post do
    after(:build) do |image_post|
      user = create(:user) unless image_post.post&.user
      image_post.post ||= Post.new(user: user, postable: image_post)

      # Attach a dummy image for testing
      unless image_post.image.attached?
        image_post.image.attach(
          io: File.open(Rails.root.join('spec', 'fixtures', 'files', 'test_image.jpg')),
          filename: 'test_image.jpg',
          content_type: 'image/jpeg'
        )
      end
    end
  end
end
