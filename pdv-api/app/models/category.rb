class Category < ApplicationRecord
  validates :name, presence: true, uniqueness: {case_sensitive: false}
  before_save :normalize_name
  
  def normalize_name
    self.name = name.strip if name.present?
  end
end
