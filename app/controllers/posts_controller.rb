class PostsController < ApplicationController
  before_action :set_post, only: [:destroy] 

  def index
    following_ids = current_user.following.pluck(:id)
    all_ids = following_ids << current_user.id
    @posts = Post.where(user_id: all_ids).order(created_at: :desc)
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to root_path, notice: 'Post was successfully created.'
    else
      # If it fails, we need to reload the posts for the index page
      @posts = Post.where(user_id: current_user.following.pluck(:id) << current_user.id).order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to root_path, notice: 'Post was successfully destroyed.'
  end
  
  private
  
  def set_post
    @post = Post.find(params[:id])
  end
  
  def post_params
    params.require(:post).permit(:content)
  end
end

