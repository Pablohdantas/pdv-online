class CreateCashRegisters < ActiveRecord::Migration[8.0]
  def change
    create_table :cash_registers do |t|
      t.references :user, null: false, foreign_key: true
      
      t.decimal :opening_balance, precision: 10, scale: 2
      t.decimal :closed_total, precision: 10, scale: 2
      
      t.datetime :opening_time
      t.datetime :closing_time
      
      t.integer :status, default: 0

      t.timestamps
    end
  end
end