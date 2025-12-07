class Product < ApplicationRecord
  belongs_to :category

  validates :name, presence: true, uniqueness: { case_sensitive: false }
  validates :code, presence: true, uniqueness: true
  
  validates :stock_quantity, numericality: { greater_than_or_equal_to: 0 }
  validates :min_stock, numericality: { greater_than_or_equal_to: 0 }

  validates :purchase_price, numericality: { greater_than_or_equal_to: 0 }
  validates :sale_price, numericality: { greater_than: 0 }

  attribute :active, :boolean, default: true
end