require 'rails_helper'

RSpec.describe "Posts", type: :request do
  let(:user) { create(:user) }

  describe "GET /posts" do
    it "displays the posts index page" do
      get posts_path
      expect(response).to have_http_status(:success)
    end

    it "shows posts from followed users when logged in" do
      sign_in user
      other_user = create(:user)
      create(:follow_request, requester: user, receiver: other_user, status: :accepted)
      post = create(:text_post, body: "Hello from followed user")
      post.post.update(user: other_user)

      get posts_path
      expect(response.body).to include("Hello from followed user")
    end
  end

  describe "GET /posts/:id" do
    let(:post) { create(:text_post) }

    it "displays a specific post" do
      get post_path(post.post)
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /posts/new" do
    context "when logged in" do
      before { sign_in user }

      it "displays the new post form" do
        get new_post_path
        expect(response).to have_http_status(:success)
      end
    end

    context "when not logged in" do
      it "redirects to sign in page" do
        get new_post_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "POST /posts" do
    context "when logged in" do
      before { sign_in user }

      context "with valid text post parameters" do
        let(:valid_params) do
          {
            post: {
              post_type: 'TextPost',
              text_post: { body: 'This is a new text post' }
            }
          }
        end

        it "creates a new text post" do
          expect {
            post posts_path, params: valid_params
          }.to change(Post, :count).by(1).and change(TextPost, :count).by(1)
        end

        it "redirects to posts index" do
          post posts_path, params: valid_params
          expect(response).to redirect_to(posts_path)
        end
      end

      context "with invalid parameters" do
        let(:invalid_params) do
          {
            post: {
              post_type: 'TextPost',
              text_post: { body: '' }
            }
          }
        end

        it "does not create a post" do
          expect {
            post posts_path, params: invalid_params
          }.not_to change(Post, :count)
        end
      end
    end

    context "when not logged in" do
      it "redirects to sign in page" do
        post posts_path, params: { post: { post_type: 'TextPost' } }
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end

  describe "DELETE /posts/:id" do
    let!(:post) { create(:text_post) }

    context "when logged in as post owner" do
      before do
        post.post.update(user: user)
        sign_in user
      end

      it "deletes the post" do
        expect {
          delete post_path(post.post)
        }.to change(Post, :count).by(-1)
      end

      it "redirects to posts index" do
        delete post_path(post.post)
        expect(response).to redirect_to(posts_path)
      end
    end

    context "when not the post owner" do
      before { sign_in create(:user) }

      it "does not delete the post" do
        expect {
          delete post_path(post.post)
        }.not_to change(Post, :count)
      end
    end
  end
end
