class Sale < ApplicationRecord
  belongs_to :user
  belongs_to :cash_register
  has_many :sale_items, dependent: :destroy

  enum :status, { pending: 0, completed: 1, canceled: 2 }, default: :pending

  validates :total, numericality: { greater_than_or_equal_to: 0 }
end