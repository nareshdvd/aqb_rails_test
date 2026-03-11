class Api::V1::PostsController < ApplicationController
  def index
    posts = Post.all
    render json: {
      posts: serialize_posts(posts)
    }
  end

  def create
    post = Post.new(post_params)
    if post.save
      render json: {
        post: serialize_post(post)
      }
    else
      render_error("Error occurred", errors: post.errors.messages)
    end
  end

  def update
    post = Post.find_by(id: params[:id])
    post.attributes = post_params
    if post.save
      render json: {
        post: serialize_post(post)
      }
    else
      render_error("Error occurred", errors: post.errors.messages)
    end
  end

  def destroy
    post = Post.find_by(id: params[:id])
    post.destroy
    render json: { status: "success" }
  end

  private

  def post_params
    params.require(:post).permit!(:title, :status, :user_id)
  end

  def serialize_posts(posts)
    posts.map do |post|
      serialize_post(post)
    end
  end

  def serialize_post(post)
    Posts::ListingSerializer.new(post)
  end
end
