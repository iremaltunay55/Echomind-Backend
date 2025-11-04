class SubscriptionSerializer
  def initialize(subscription)
    @subscription = subscription
  end

  def as_json(*)
    {
      id: subscription.id,
      status: subscription.status,
      auto_renew: subscription.auto_renew,
      started_at: subscription.started_at,
      expires_at: subscription.expires_at,
      payment_provider: subscription.payment_provider,
      payment_reference: subscription.payment_reference,
      metadata: subscription.metadata,
      package: PackageSerializer.new(subscription.package, include_features: false).as_json,
      user_id: subscription.user_id,
      created_at: subscription.created_at,
      updated_at: subscription.updated_at
    }
  end

  private

  attr_reader :subscription
end
