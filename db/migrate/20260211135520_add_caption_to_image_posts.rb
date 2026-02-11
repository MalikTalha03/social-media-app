class AddCaptionToImagePosts < ActiveRecord::Migration[8.1]
  def change
    add_column :image_posts, :caption, :text
  end
end
