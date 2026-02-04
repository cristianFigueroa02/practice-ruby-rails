class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.string :name
      t.string :color
      t.text :description
      t.integer :position
      t.boolean :active
      t.decimal :budget

      t.timestamps
    end
  end
end
