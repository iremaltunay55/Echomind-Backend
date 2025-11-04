module Api
  module V1
    module Auth
      class RegistrationsController < ApplicationController
        def create
          user = User.new(registration_params)

          if user.save
            render_success(auth_payload_for(user), status: :created)
          else
            render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
          end
        end

        private

        def registration_params
          params.require(:user).permit(
            :first_name,
            :last_name,
            :email,
            :password,
            :password_confirmation,
            :language_level,
            :native_language,
            :learning_goal
          )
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
          exp = 24.hours.from_now
          token = JsonWebToken.encode({ sub: user.id, role: user.role, exp: exp.to_i })
          [token, exp]
        end
      end
    end
  end
end
