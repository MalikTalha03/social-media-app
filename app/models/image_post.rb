class ImagePost < ApplicationRecord
  has_one_attached :image
  has_one :post, as: :postable, dependent: :destroy

  validate :image_presence
  validate :image_type
  validates :caption, length: { maximum: 500 }

  private
  def image_presence
    unless image.attached?
      errors.add(:image, "must be attached")
    end
  end
  def image_type
    if image.attached? && !image.content_type.in?(%w[image/jpeg image/jpg image/png image/webp])
      errors.add(:image, "must be a JPEG, JPG, PNG, or WEBP file")
    end
  end
end
