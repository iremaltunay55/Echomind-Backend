module Api
  module V1
    module Admin
      class PackagesController < BaseController
        def index
          packages = Package.order(created_at: :desc)
          render_success(packages: packages.map { PackageSerializer.new(_1).as_json })
        end

        def show
          render_success(package: PackageSerializer.new(package).as_json)
        end

        def create
          pkg = Package.new(package_params)
          if pkg.save
            render_success({ package: PackageSerializer.new(pkg).as_json }, status: :created)
          else
            render json: { errors: pkg.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def update
          if package.update(package_params)
            render_success(package: PackageSerializer.new(package).as_json)
          else
            render json: { errors: package.errors.full_messages }, status: :unprocessable_entity
          end
        end

        def destroy
          if package.subscriptions.exists?
            return render json: { error: "Cannot delete a package with subscriptions" }, status: :unprocessable_entity
          end

          package.destroy!
          head :no_content
        end

        private

        def package
          @package ||= Package.find(params[:id])
        end

        def package_params
          params.require(:package).permit(
            :title,
            :slug,
            :description,
            :level,
            :price_cents,
            :currency,
            :duration_in_days,
            :feature_summary,
            :active
          )
        end
      end
    end
  end
end


