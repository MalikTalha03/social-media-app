require 'rails_helper'

RSpec.describe "Comments", type: :request do
  let(:user) { create(:user) }
  let(:post) { create(:text_post) }

  describe "POST /comments" do
    context "when logged in" do
      before { sign_in user }

      context "with valid parameters" do
        let(:valid_params) do
          {
            post_id: post.post.id,
            body: 'This is a great comment!'
          }
        end

        it "creates a new comment" do
          expect {
            post comments_path, params: valid_params
          }.to change(Comment, :count).by(1)
        end

        it "redirects to the post" do
          post comments_path, params: valid_params
          expect(response).to redirect_to(post_path(post.post))
        end
      end

      context "with invalid parameters" do
        let(:invalid_params) do
          {
            post_id: post.post.id,
            body: ''
          }
        end

        it "does not create a comment" do
          expect {
            post comments_path, params: invalid_params
          }.not_to change(Comment, :count)
        end
      end
    end

    context "when not logged in" do
      it "redirects to sign in page" do
        post comments_path, params: { post_id: post.post.id, body: 'Comment' }
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "DELETE /comments/:id" do
    let!(:comment) { create(:comment, user: user, post: post.post) }

    context "when logged in as comment owner" do
      before { sign_in user }

      it "deletes the comment" do
        expect {
          delete comment_path(comment)
        }.to change(Comment, :count).by(-1)
      end

      it "redirects to the post" do
        delete comment_path(comment)
        expect(response).to redirect_to(post_path(post.post))
      end
    end

    context "when not the comment owner" do
      before { sign_in create(:user) }

      it "does not delete the comment" do
        expect {
          delete comment_path(comment)
        }.not_to change(Comment, :count)
      end
    end
  end
end
