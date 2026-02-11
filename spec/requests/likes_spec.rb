require 'rails_helper'

RSpec.describe "Likes", type: :request do
  let(:user) { create(:user) }
  let(:post) { create(:text_post) }

  describe "POST /posts/:id/like" do
    context "when logged in" do
      before { sign_in user }

      it "creates a new like" do
        expect {
          post like_post_path(post.post)
        }.to change(Like, :count).by(1)
      end

      it "redirects back to the post" do
        post like_post_path(post.post)
        expect(response).to redirect_to(post_path(post.post))
      end

      context "when already liked" do
        before { create(:like, user: user, post: post.post) }

        it "does not create a duplicate like" do
          expect {
            post like_post_path(post.post)
          }.not_to change(Like, :count)
        end
      end
    end

    context "when not logged in" do
      it "redirects to sign in page" do
        post like_post_path(post.post)
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "DELETE /posts/:id/like" do
    context "when logged in" do
      before { sign_in user }

      context "when like exists" do
        before { create(:like, user: user, post: post.post) }

        it "removes the like" do
          expect {
            delete like_post_path(post.post)
          }.to change(Like, :count).by(-1)
        end

        it "redirects back to the post" do
          delete like_post_path(post.post)
          expect(response).to redirect_to(post_path(post.post))
        end
      end
    end

    context "when not logged in" do
      it "redirects to sign in page" do
        delete like_post_path(post.post)
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end
