class Sentence < ApplicationRecord
  belongs_to :lesson

  validates :text, presence: true
  validates :order_index, numericality: { greater_than_or_equal_to: 0 }

  default_scope { order(:order_index, :id) }
end


