class Pokemon < ApplicationRecord
    has_one_attached :front_sprite
    has_one_attached :back_sprite
    has_one_attached :front_shiny
    has_one_attached :back_shiny
    
    has_many :type_pokemons
    has_many :types, through: :type_pokemons
end
