module Api
  module V1
    module Auth
      class SessionsController < ApplicationController
        def create
          user = User.find_by(email: session_params[:email].to_s.downcase)

          if user&.authenticate(session_params[:password])
            user.update!(last_sign_in_at: Time.current)
            render_success(auth_payload_for(user))
          else
            render json: { error: "Invalid email or password" }, status: :unauthorized
          end
        end

        def destroy
          head :no_content
        end

        private

        def session_params
          params.require(:session).permit(:email, :password)
        end

        def auth_payload_for(user)
          token, exp = build_token_for(user)

          {
            token:,
            token_type: "Bearer",
            expires_at: exp.iso8601,
            user: UserSerializer.new(user)
          }
        end

        def build_token_for(user)
          exp = token_expiration_for(user)
          token = JsonWebToken.encode({ sub: user.id, role: user.role, exp: exp.to_i })
          [token, exp]
        end

        def token_expiration_for(user)
          (user.admin_role? ? 12.hours : 24.hours).from_now
        end
      end
    end
  end
end
