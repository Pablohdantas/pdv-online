class CreateSaleItems < ActiveRecord::Migration[8.0]
  def change
    create_table :sale_items do |t|
      t.references :sale, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      
      t.decimal :quantity, precision: 10, scale: 3
      
      t.decimal :unit_price, precision: 10, scale: 2
      
      t.decimal :total_price, precision: 10, scale: 2

      t.timestamps
    end
  end
end