class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy]

  def index
    # Filter posts where published_at is NULL (immediately published) or published_at <= current time
    # published_at is stored as datetime timestamp
    current_time = Time.current
    @posts = Post.where('published_at IS NULL OR published_at <= ?', current_time)
                 .order(Arel.sql('COALESCE(published_at, created_at) DESC'))
  end

  def show
    unless @post.published?
      redirect_to posts_path, alert: 'This post is scheduled for future publication and is not yet available.'
      return
    end
  end

  def new
    @post = Post.new
    # No need to set published_at for new posts - will be set on create
  end
  
  def edit
    # Frontend JavaScript handles timezone conversion for display
  end

  def create
    @post = Post.new(post_params)
    
    # If published_at is blank, set to current time for immediate publishing
    # Frontend sends UTC datetime string, Rails will parse it automatically
    if @post.published_at.blank?
      @post.published_at = Time.current.utc
    end

    if @post.save
      redirect_to @post, notice: 'Post was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end


  def update
    # If published_at is blank, set to current time for immediate publishing
    # Frontend sends UTC datetime string, Rails will parse it automatically
    post_params_parsed = post_params.dup
    if post_params_parsed[:published_at].blank?
      post_params_parsed[:published_at] = Time.current.utc
    end
    
    if @post.update(post_params_parsed)
      redirect_to @post, notice: 'Post was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_url, notice: 'Post was successfully deleted.'
  end

  private

  def set_post
    @post = Post.find(params[:id])
    # For edit/update/destroy, allow access to unpublished posts
    # Only show action is restricted to published posts
  end

  def post_params
    params.require(:post).permit(:title, :body, :published_at)
  end
end

