class PostsController < ApplicationController
	before_action :authenticate_user, only: [:create, :update]

	def create
		post = @current_user.posts.new(posts_params)
		if post.save
			render json: {post: post}, status: :ok
		else
			render json: {errors: post.errors}, status: :unprocessable_entity
		end
	end

	def update
		post = @current_user.posts.find_by_id(params[:id])
		if post
			if post.update(posts_params)
				render json: {post: post}, status: :ok
			else
				render json: {errors: post.errors}, status: :unprocessable_entity
			end
		else
			render json: {errors: 'not found'}, status: 404
		end
	end

	def index
		posts = Post.all
		render json: {posts: posts}, status: :ok
	end


	private

	def posts_params
		params.permit(:title, :status)
	end
end
