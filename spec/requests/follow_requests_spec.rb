require 'rails_helper'

RSpec.describe "FollowRequests", type: :request do
  let(:user) { create(:user) }
  let(:other_user) { create(:user) }

  describe "POST /follow_requests" do
    context "when logged in" do
      before { sign_in user }

      context "with valid followee" do
        it "creates a new follow request" do
          expect {
            post follow_requests_path, params: { receiver_id: other_user.id }
          }.to change(FollowRequest, :count).by(1)
        end

        it "creates a pending follow request" do
          post follow_requests_path, params: { receiver_id: other_user.id }
          expect(FollowRequest.last.status).to eq('pending')
        end
      end

      context "when trying to follow yourself" do
        it "does not create a follow request" do
          expect {
            post follow_requests_path, params: { receiver_id: user.id }
          }.not_to change(FollowRequest, :count)
        end
      end
    end

    context "when not logged in" do
      it "redirects to sign in page" do
        post follow_requests_path, params: { receiver_id: other_user.id }
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "PATCH /follow_requests/:id/accept" do
    let!(:follow_request) { create(:follow_request, requester: other_user, receiver: user) }

    context "when logged in as receiver" do
      before { sign_in user }

      it "accepts the follow request" do
        patch accept_follow_request_path(follow_request)
        expect(follow_request.reload.status).to eq('accepted')
      end
    end

    context "when not the receiver" do
      before { sign_in create(:user) }

      it "does not accept the follow request" do
        patch accept_follow_request_path(follow_request)
        expect(follow_request.reload.status).to eq('pending')
      end
    end
  end

  describe "PATCH /follow_requests/:id/reject" do
    let!(:follow_request) { create(:follow_request, requester: other_user, receiver: user) }

    context "when logged in as receiver" do
      before { sign_in user }

      it "rejects the follow request" do
        patch reject_follow_request_path(follow_request)
        expect(follow_request.reload.status).to eq('rejected')
      end
    end
  end

  describe "DELETE /follow_requests/:id" do
    let!(:follow_request) { create(:follow_request, requester: user, receiver: other_user, status: :accepted) }

    context "when logged in as requester" do
      before { sign_in user }

      it "deletes the follow request (unfollows)" do
        expect {
          delete follow_request_path(follow_request)
        }.to change(FollowRequest, :count).by(-1)
      end
    end

    context "when not the requester" do
      before { sign_in create(:user) }

      it "does not delete the follow request" do
        expect {
          delete follow_request_path(follow_request)
        }.not_to change(FollowRequest, :count)
      end
    end
  end
end
