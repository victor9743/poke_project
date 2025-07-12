class CreateTypePokemons < ActiveRecord::Migration[7.2]
  def change
    create_table :type_pokemons do |t|
      t.references :pokemon, null: false, foreign_key: {on_delete: :cascade}
      t.references :type, null: false, foreign_key: {on_delete: :cascade}

      t.timestamps
    end
  end
end
