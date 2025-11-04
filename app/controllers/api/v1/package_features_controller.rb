module Api
  module V1
    class PackageFeaturesController < ApplicationController
      def index
        package = Package.find_by(slug: params[:package_id]) || Package.find(params[:package_id])
        features = package.package_features
        render_success(features: features.map { PackageFeatureSerializer.new(_1).as_json })
      end
    end
  end
end
