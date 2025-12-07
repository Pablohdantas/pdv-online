class ProductBlueprint < Blueprinter::Base
  identifier :id
  
  fields :name, :code, :active
  
  field :stock_quantity do |product|
    product.stock_quantity.to_f
  end

  field :min_stock do |product|
    product.min_stock.to_f
  end

  field :sale_price do |product|
    product.sale_price.to_f
  end
  
  field :purchase_price do |product|
    product.purchase_price.to_f
  end
  
  association :category, blueprint: CategoryBlueprint
end