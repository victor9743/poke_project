module Pokeapi
  class PokemonFetcher
    include HTTParty
    base_uri 'https://pokeapi.co/api/v2'

    def self.fetch(name)
      response = get("/pokemon/#{name.downcase}")
      if response.success?
        JSON.parse(response.body)
      else
        raise false
      end
    end

    def self.list_all(limit = 151, offset = 0)
      response = get("/pokemon?limit=#{limit}&offset=#{offset}")
      raise "Erro ao buscar lista de pokémons" unless response.success?
      JSON.parse(response.body)['results']
    end

    def self.regions
        response = get("/region")
      if response.success?
        JSON.parse(response.body)
      else
        raise false
      end
    end

    def self.type_all
      response = get("/type")
      raise "Erro ao buscar tipos" unless response.success?

      JSON.parse(response.body)['results']
    end

    def self.items_all(limit = 1000, offset = 0)
      response = get("/item?limit=#{limit}&offset=#{offset}")
      raise "Erro ao buscar itens" unless response.success?
      JSON.parse(response.body)['results']
    end
  end
end