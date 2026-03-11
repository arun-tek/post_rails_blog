class ApplicationController < ActionController::API
	def authenticate_user
		header = request.headers['Authorization']
		token = header.split(' ').last if header

		begin
			decoded = JwtToken.decode(token)
			@current_user=User.find(decoded[:user_id])
		rescue
			render json: { error: 'Unauthorized' }, status: :unauthorized
		end
	end
end
