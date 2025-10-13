class Cart < ApplicationRecord
  has_many :line_items, dependent: :destroy

  def add_product(product_id)
    item = line_items.find_by(product_id: product_id)
    if item
      item.quantity += 1
    else
      item = line_items.build(product_id: product_id, quantity: 1)
    end
    item
  end

  def total
    line_items.includes(:product).sum { |li| li.subtotal }
  end

  def total_cents
    line_items.includes(:product).sum { |li| li.subtotal_cents }
  end

  def items_count
    line_items.sum(:quantity)
  end
end
