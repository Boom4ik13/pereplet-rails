class CreatePhotos < ActiveRecord::Migration[7.2]
  def change
    create_table :photos, id: :uuid do |t|
      t.references :project, null: false, foreign_key: true, type: :uuid
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.string :original_filename, null: false
      t.string :file_path
      t.integer :file_size, null: false
      t.string :source, null: false, default: 'upload'
      t.integer :width, null: false
      t.integer :height, null: false
      t.string :format
      t.json :ai_analysis
      t.float :quality_score
      t.integer :faces_count
      t.integer :page_number
      t.float :position_x
      t.float :position_y
      t.float :scale
      t.float :rotation
      t.string :processing_status, null: false, default: 'pending'
      t.timestamp :created_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }
      t.timestamp :updated_at, null: false, default: -> { 'CURRENT_TIMESTAMP' }
    end
    
    add_index :photos, [:project_id, :created_at]
    add_index :photos, :user_id
  end
end