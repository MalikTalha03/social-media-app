FactoryBot.define do
  factory :follow_request do
    association :requester, factory: :user
    association :receiver, factory: :user
    status { :pending }

    trait :accepted do
      status { :accepted }
    end

    trait :rejected do
      status { :rejected }
    end
  end
end
