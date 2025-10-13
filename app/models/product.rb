class Product < ApplicationRecord
  has_many :line_items
  validates :name, :price, presence: true
end