class AddBodyPartToExercises < ActiveRecord::Migration[8.1]
  def change
    add_column :exercises, :body_part, :string, null: false, default: "その他"
  end
end
