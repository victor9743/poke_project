class CreatePokemons < ActiveRecord::Migration[7.2]
  def change
    create_table :pokemons do |t|
      t.string :name, null: false

      t.timestamps
    end
    add_index :pokemons, :name, unique: true
  end
end
