require 'open-uri'
ActiveRecord::Base.transaction do
    if Region.count == 0
        data = Pokeapi::PokemonFetcher.regions

        if data
            data['results'].each do |regiao|
                Region.create!(
                    name: regiao['name']
                )
            end
        end

        puts 'regioes cadastradas'
    end

    if Type.count == 0
        data = Pokeapi::PokemonFetcher.type_all

        data.each do |type|
            Type.create!(
                name: type['name']
            )
        end

        puts 'tipos cadastrados'
    end

    if Pokemon.count == 0
        data_pokemon = Pokeapi::PokemonFetcher.list_all

        data_pokemon.each do |pok|

            pokemon = Pokemon.new(
                name: pok['name']
            )

            pokemon.save!

            data = Pokeapi::PokemonFetcher.fetch(pokemon.name)
            data['types'].each do |type|
                TypePokemon.create!(
                    pokemon: pokemon,
                    type: Type.find_by(name: type['type']['name'])
                )
            end
        end

        puts 'pokemons e tipos cadastrados'
    end

    items = Pokeapi::PokemonFetcher.items_all
    items.each do |i|
        item = Item.new(
            name: i['name']
        )

        item.save!

        puts 'item cadastrados'
    end
rescue => e
    puts e.message
end