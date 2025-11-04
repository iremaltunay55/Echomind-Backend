module Api
  module V1
    class SubscriptionsController < Api::V1::BaseController
      def index
        subscriptions = current_user.subscriptions.order(created_at: :desc)
        render_success(subscriptions: subscriptions.map { SubscriptionSerializer.new(_1).as_json })
      end

      def show
        subscription = current_user.subscriptions.find(params[:id])
        render_success(subscription: SubscriptionSerializer.new(subscription).as_json)
      end

      def create
        package = Package.find(subscription_params[:package_id])

        if current_user.subscriptions.active.exists?(package:)
          return render json: { error: "You already have an active subscription for this package" }, status: :unprocessable_entity
        end

        subscription = current_user.subscriptions.build(subscription_params.except(:package_id))
        subscription.package = package

        if subscription.save
          SubscriptionActivationService.new(subscription:).call
          subscription.reload
          render_success(subscription: SubscriptionSerializer.new(subscription).as_json, status: :created)
        else
          render json: { errors: subscription.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        subscription = current_user.subscriptions.find(params[:id])

        permitted = update_params
        subscription.mark_cancelled! if cancel_request?(subscription, permitted)

        attributes = permitted.to_h.except("status")
        if attributes.empty? || subscription.update(attributes)
          subscription.reload
          render_success(subscription: SubscriptionSerializer.new(subscription).as_json)
        else
          render json: { errors: subscription.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def subscription_params
        params.require(:subscription).permit(
          :package_id,
          :payment_provider,
          :payment_reference,
          :auto_renew,
          metadata: {}
        )
      end

      def update_params
        params.require(:subscription).permit(:auto_renew, :status, metadata: {})
      end

      def cancel_request?(subscription, permitted)
        permitted[:status].to_s == "cancelled" && !subscription.cancelled_status?
      end
    end
  end
end
