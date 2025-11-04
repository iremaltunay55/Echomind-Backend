class PackageFeature < ApplicationRecord
  belongs_to :package

  validates :title, presence: true
  validates :order_index, numericality: { greater_than_or_equal_to: 0 }
end
