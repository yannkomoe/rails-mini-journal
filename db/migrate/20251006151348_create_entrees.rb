class CreateEntrees < ActiveRecord::Migration[8.0]
  def change
    create_table :entrees do |t|
      t.string :titre
      t.text :contenu
      t.string :humeur

      t.timestamps
    end
  end
end
