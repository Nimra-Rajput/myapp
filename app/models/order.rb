class Order < ApplicationRecord
  belongs_to :user, optional: true
  validates :stripe_payment_intent_id, presence: true, uniqueness: true
  validates :total_cents, numericality: { greater_than_or_equal_to: 0 }
end
