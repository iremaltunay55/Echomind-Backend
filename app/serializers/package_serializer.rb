class PackageSerializer
  def initialize(package, include_features: true)
    @package = package
    @include_features = include_features
  end

  def as_json(*)
    {
      id: package.id,
      title: package.title,
      slug: package.slug,
      description: package.description,
      level: package.level,
      price_cents: package.price_cents,
      price_amount: package.price_amount,
      currency: package.currency,
      duration_in_days: package.duration_in_days,
      feature_summary: package.feature_summary,
      active: package.active,
      features: features_payload,
      created_at: package.created_at,
      updated_at: package.updated_at
    }
  end

  private

  attr_reader :package, :include_features

  def features_payload
    return [] unless include_features

    package.package_features.map { PackageFeatureSerializer.new(_1).as_json }
  end
end
