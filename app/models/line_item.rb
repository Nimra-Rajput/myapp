class LineItem < ApplicationRecord
  belongs_to :cart
  belongs_to :product

  validates :quantity, numericality: { greater_than: 0 }

  def unit_amount_cents
    (product.price.to_f * 100).round
  end

  def subtotal
    product.price * quantity
  end

  def subtotal_cents
    unit_amount_cents * quantity
  end
end
