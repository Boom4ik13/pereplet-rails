class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.references :project, null: false, foreign_key: true, type: :uuid
      t.string :status, null: false, default: 'pending'
      t.string :order_number, null: false
      t.decimal :total_price, null: false, precision: 10, scale: 2
      t.json :delivery_info
      t.json :payment_data
      t.timestamp :created_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.timestamp :updated_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    
    add_index :orders, :order_number, unique: true
    add_index :orders, [:user_id, :created_at]
  end
end