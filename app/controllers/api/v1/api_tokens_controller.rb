module Api
  module V1
    class ApiTokensController < ActionController::API
      def create
        authenticated_user = User.authenticate_by(user_params)
        if authenticated_user
          token = issue_token(user: authenticated_user)
          render json: { string: token[:raw_string], token: token[:token] }, status: :created
        else
          render json: { errors: "Invalid credentials " }, status: :unprocessable_content
        end
      end

      private

      def issue_token(user:)
        token = ApiToken.generate_for(user: user)
      end

      def user_params
        params.expect(user: [ :email_address, :password ])
      end
    end
  end
end
