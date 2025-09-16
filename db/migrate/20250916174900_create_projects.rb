class CreateProjects < ActiveRecord::Migration[7.2]
  def change
    create_table :projects, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.string :title, null: false
      t.text :description
      t.string :status, null: false, default: 'draft'
      t.string :format, null: false
      t.integer :page_count, null: false
      t.json :layout_data
      t.timestamp :created_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.timestamp :updated_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    
    add_index :projects, [:user_id, :created_at]
  end
end