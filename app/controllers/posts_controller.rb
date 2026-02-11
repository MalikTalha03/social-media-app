class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post, only: [ :show, :destroy ]

  # GET /posts or /feed
  def index
    following_ids = current_user.following.pluck(:id)
    @posts = Post.includes(:likes, :comments, :user, :postable)
                 .where(user_id: [ current_user.id ] + following_ids)
                 .order(created_at: :desc)
  end

  # GET /posts/new
  def new
    # Render the create form
  end

  # GET /posts/:id
  def show
    # @post is loaded by before_action :set_post
  end

  # POST /posts
  def create
    postable_type = params[:postable_type]

    # Build polymorphic postable object
    case postable_type
    when "TextPost"
      postable_object = TextPost.new(body: params[:body])
    when "ImagePost"
      postable_object = ImagePost.new(caption: params[:caption])
      postable_object.image.attach(params[:image]) if params[:image].present?
    else
      render json: { error: "Invalid post type" }, status: :unprocessable_entity and return
    end

    # Save postable object
    unless postable_object.save
      render json: postable_object.errors, status: :unprocessable_entity and return
    end

    # Build Post linked to current_user and postable
    @post = current_user.posts.build(postable: postable_object)

    if @post.save
      render :show, status: :created
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end

  # DELETE /posts/:id
  def destroy
    if @post.user == current_user
      @post.destroy
      head :no_content
    else
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end

  private

  def set_post
    @post = Post.includes(:likes, :comments, :user, :postable).find(params[:id])
  end

  # Optional strong params (not strictly needed since postable is built manually)
  def post_params
    params.permit(:postable_type, :body, :image)
  end
end
