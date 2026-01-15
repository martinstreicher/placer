namespace :placer do
  namespace :db do
    desc "Migrate the Placer engine database"
    task migrate: :environment do
      with_engine_connection do
        ActiveRecord::MigrationContext.new(Placer::Engine.root.join("db/migrate")).migrate
      end
      puts "Placer database migrated."
    end

    desc "Seed the Placer engine database"
    task seed: :environment do
      with_engine_connection do
        load(Placer::Engine.root.join("db/seeds.rb"))
      end
      puts "Placer database seeded."
    end
  end
end

def with_engine_connection
  original_config = ActiveRecord::Base.connection_db_config
  
  # Connect to the engine's database
  ActiveRecord::Base.establish_connection(
    adapter: "sqlite3",
    database: "db/placer.sqlite3"
  )
  
  yield
  
ensure
  # Restore original connection
  ActiveRecord::Base.establish_connection(original_config)
end
