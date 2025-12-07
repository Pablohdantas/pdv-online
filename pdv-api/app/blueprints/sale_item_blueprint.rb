class SaleItemBlueprint < Blueprinter::Base
  identifier :id
  
  fields :quantity

  field :unit_price do |item| item.unit_price.to_f end
  field :total_price do |item| item.total_price.to_f end

  field :product_name do |item|
    item.product.name
  end
end