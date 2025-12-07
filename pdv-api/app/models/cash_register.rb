class CashRegister < ApplicationRecord
  belongs_to :user
  has_many :sales

  enum :status, { open: 0, closed: 1 }, default: :open

  validates :opening_balance, numericality: { greater_than_or_equal_to: 0 }

  validate :only_one_open_register_per_user, on: :create

  private

  def only_one_open_register_per_user
    if user.cash_registers.where(status: :open).exists?
      errors.add(:base, "Você já possui um caixa aberto. Feche-o antes de abrir outro.")
    end
  end
end