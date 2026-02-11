class FollowRequestsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_follow_request, only: [ :update, :destroy ]

  def create
    receiver_id = params[:follow_request][:receiver_id]

    # Check if already following or request exists
    existing_request = current_user.sent_follow_requests.find_by(receiver_id: receiver_id)
    if existing_request
      redirect_back fallback_location: users_path, alert: "Follow request already sent or already following"
      return
    end

    @follow_request = current_user.sent_follow_requests.build(receiver_id: receiver_id, status: :pending)
    if @follow_request.save
      redirect_back fallback_location: users_path, notice: "Follow request sent!"
    else
      redirect_back fallback_location: users_path, alert: "Unable to send follow request"
    end
  end

  def update
    # Only the receiver can accept/reject
    unless @follow_request.receiver == current_user
      redirect_back fallback_location: root_path, alert: "Unauthorized"
      return
    end

    if @follow_request.update(follow_request_params)
      status_text = @follow_request.accepted? ? "accepted" : "rejected"
      redirect_back fallback_location: users_path, notice: "Follow request #{status_text}!"
    else
      redirect_back fallback_location: users_path, alert: "Unable to update follow request"
    end
  end

  def destroy
    # Only the requester can cancel their own request
    unless @follow_request.requester == current_user
      redirect_back fallback_location: root_path, alert: "Unauthorized"
      return
    end

    @follow_request.destroy
    action_text = @follow_request.accepted? ? "Unfollowed successfully" : "Follow request cancelled"
    redirect_back fallback_location: users_path, notice: action_text
  end

  private

  def set_follow_request
    @follow_request = FollowRequest.find(params[:id])
  end

  def follow_request_params
    params.require(:follow_request).permit(:status)
  end
end
