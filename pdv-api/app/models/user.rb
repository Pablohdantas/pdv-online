class User < ApplicationRecord
  has_secure_password

  has_many :sales
  has_many :cash_registers
  enum :role, {admin:0, caixa:1}
  
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true
  validates :role, presence: true

end
  