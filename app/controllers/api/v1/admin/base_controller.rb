module Api
  module V1
    module Admin
      class BaseController < ::Api::V1::BaseController
        before_action :authorize_admin!
      end
    end
  end
end


