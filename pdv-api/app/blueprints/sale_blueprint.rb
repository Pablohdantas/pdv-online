class SaleBlueprint < Blueprinter::Base
  identifier :id
  
  field :total do |sale| sale.total.to_f end
  field :status
  
  field :date do |sale|
    sale.created_at.strftime("%d/%m/%Y %H:%M")
  end

  association :user, blueprint: UserBlueprint

  association :sale_items, blueprint: SaleItemBlueprint, name: :items
end