module Api
  module V1
    class SessionsController < ApplicationController
      def create
        # Veritabanında e-posta eşleşmesini ara
        user = User.find_by(email: params[:email])

        # Kullanıcı bulunduysa ve şifresi doğruysa
        if user && user.authenticate(params[:password])
          render json: {
            status: "OK",
            message: "Login successful",
            token: "auth_token_#{user.id}",
            user: user
          }, status: :ok
        else
          render json: {
            status: "Unauthorized",
            message: "Invalid email or password"
          }, status: :unauthorized
        end
      end
    end
  end
end
