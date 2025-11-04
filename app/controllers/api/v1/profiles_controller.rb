module Api
  module V1
    class ProfilesController < Api::V1::BaseController
      def show
        render_success(user: UserSerializer.new(current_user))
      end

      def update
        if current_user.update(profile_params)
          render_success(user: UserSerializer.new(current_user))
        else
          render json: { errors: current_user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def profile_params
        params.require(:user).permit(
          :first_name,
          :last_name,
          :language_level,
          :native_language,
          :learning_goal,
          :avatar_url
        )
      end
    end
  end
end
