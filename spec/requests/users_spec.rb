require 'rails_helper'

RSpec.describe "Users", type: :request do
  let(:user) { create(:user) }

  describe "GET /users" do
    it "displays the users index page" do
      get users_path
      expect(response).to have_http_status(:success)
    end

    it "lists all users" do
      user1 = create(:user, username: 'alice')
      user2 = create(:user, username: 'bob')

      get users_path
      expect(response.body).to include('alice')
      expect(response.body).to include('bob')
    end
  end

  describe "GET /users/:id" do
    it "displays a user profile" do
      get user_path(user)
      expect(response).to have_http_status(:success)
    end

    it "shows user's posts" do
      post = create(:text_post, body: "User's post")
      post.post.update(user: user)

      get user_path(user)
      expect(response.body).to include("User's post")
    end
  end

  describe "GET /users/:id/edit" do
    context "when logged in as the user" do
      before { sign_in user }

      it "displays the edit form" do
        get edit_user_path(user)
        expect(response).to have_http_status(:success)
      end
    end

    context "when not logged in" do
      it "redirects to sign in page" do
        get edit_user_path(user)
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    context "when logged in as different user" do
      before { sign_in create(:user) }

      it "redirects to root path" do
        get edit_user_path(user)
        expect(response).to redirect_to(root_path)
      end
    end
  end

  describe "PATCH /users/:id" do
    context "when logged in as the user" do
      before { sign_in user }

      context "with valid parameters" do
        let(:new_attributes) do
          {
            user: {
              username: 'newusername',
              bio: 'New bio'
            }
          }
        end

        it "updates the user" do
          patch user_path(user), params: new_attributes
          user.reload
          expect(user.username).to eq('newusername')
          expect(user.bio).to eq('New bio')
        end

        it "redirects to user profile" do
          patch user_path(user), params: new_attributes
          expect(response).to redirect_to(user_path(user))
        end
      end

      context "with invalid parameters" do
        let(:invalid_attributes) do
          {
            user: {
              username: ''
            }
          }
        end

        it "does not update the user" do
          original_username = user.username
          patch user_path(user), params: invalid_attributes
          user.reload
          expect(user.username).to eq(original_username)
        end
      end
    end

    context "when not logged in" do
      it "redirects to sign in page" do
        patch user_path(user), params: { user: { username: 'new' } }
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end
