module Api
  module V1
    class PackagesController < ApplicationController
      def index
        packages = Package.active.order(:price_cents)
        render_success(packages: packages.map { PackageSerializer.new(_1).as_json })
      end

      def show
        package = find_package
        render_success(package: PackageSerializer.new(package).as_json)
      end

      private

      def find_package
        Package.find_by(slug: params[:id]) || Package.find(params[:id])
      end
    end
  end
end
