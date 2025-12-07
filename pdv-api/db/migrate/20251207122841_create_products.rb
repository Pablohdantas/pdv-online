class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name
      t.references :category, null: false, foreign_key: true
      t.decimal :stock_quantity, precision: 10, scale: 3
      t.decimal :purchase_price, precision: 10, scale: 2
      t.decimal :sale_price, precision: 10, scale: 2
      t.string :code
      t.decimal :min_stock, precision: 10, scale: 3
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
