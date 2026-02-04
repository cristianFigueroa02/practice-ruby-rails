class AddSecondColorToCategories < ActiveRecord::Migration[8.1]
  def change
    add_column :categories, :second_color, :string
  end
end
