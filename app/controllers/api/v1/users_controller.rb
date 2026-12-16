module Api
  module V1
    class UsersController < ActionController::API
      def create
        user = User.new(user_params)

        if user.save
          render json: { id: user.id, email_address: user.email_address }, status: :created
        else
          render json: { errors: user.errors.full_messages }, status: :unprocessable_content
        end
      end

      private

      def user_params
        params.expect(user: [ :email_address, :password ])
      end
    end
  end
end
