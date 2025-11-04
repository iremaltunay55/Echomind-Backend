class PackageFeatureSerializer
  def initialize(feature)
    @feature = feature
  end

  def as_json(*)
    {
      id: feature.id,
      title: feature.title,
      description: feature.description,
      order_index: feature.order_index
    }
  end

  private

  attr_reader :feature
end
