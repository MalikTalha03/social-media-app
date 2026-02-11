class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post, only: [ :create ]
  before_action :set_comment, only: [ :destroy ]

  def create
    comment = @post.comments.build(comment_params.merge(user: current_user))
    if comment.save
      redirect_back fallback_location: root_path, notice: "Comment posted!"
    else
      redirect_back fallback_location: root_path, alert: "Unable to post comment"
    end
  end

  def destroy
    if @comment.user == current_user
      @comment.destroy
      redirect_back fallback_location: root_path, notice: "Comment deleted!"
    else
      redirect_back fallback_location: root_path, alert: "Unauthorized"
    end
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def set_comment
    @comment = Comment.find(params[:id])
  end

  def comment_params
    params.permit(:body)
  end
end
