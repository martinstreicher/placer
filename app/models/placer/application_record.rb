module Placer
  class ApplicationRecord < ActiveRecord::Base
    self.abstract_class = true

    # Connect to a private, isolated database for the engine
    establish_connection(
      adapter: "sqlite3",
      database: "db/placer.sqlite3"
    )
  end
end
