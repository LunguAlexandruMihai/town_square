class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.references :group, null: false, foreign_key: true
      t.references :author, null: true, foreign_key: { to_table: :users }
      t.string :title, null: false
      t.string :description
      t.date :date
      t.boolean :allow_in_town_square, default: false
      t.string :author_name, null: false
      t.timestamps
    end
  end
end
