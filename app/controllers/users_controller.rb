class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user, only: [ :show ]
  before_action :require_current_user, only: [ :edit, :update ]

  def index
    @users = User.where.not(id: current_user.id).order(created_at: :desc)
  end

  def show
    @posts = @user.posts.includes(:postable, :likes, :comments, :user).order(created_at: :desc)
    @followers_count = @user.followers.count
    @following_count = @user.following.count

    # Check follow request status
    @follow_request = FollowRequest.find_by(
      requester_id: current_user.id,
      receiver_id: @user.id
    )
    @received_follow_request = FollowRequest.find_by(
      requester_id: @user.id,
      receiver_id: current_user.id
    )
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "Profile updated successfully!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def require_current_user
    unless current_user.id == params[:id].to_i
      redirect_to root_path, alert: "You can only edit your own profile"
    end
  end

  def user_params
    params.require(:user).permit(:username, :bio, :avatar)
  end
end
