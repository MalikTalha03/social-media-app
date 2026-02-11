class TextPost < ApplicationRecord
  has_one :post, as: :postable, dependent: :destroy
  validates :body, presence: true
end
