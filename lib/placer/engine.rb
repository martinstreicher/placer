module Placer
  class Engine < ::Rails::Engine
    isolate_namespace Placer

    initializer "placer.importmap", before: "importmap" do |app|
      # NOTE: this will add pins from this engine to the main app
      # https://github.com/rails/importmap-rails#composing-import-maps
      if app.config.respond_to?(:importmap)
        app.config.importmap.paths << Engine.root.join("config/importmap.rb")
        app.config.importmap.cache_sweepers << Engine.root.join("app/javascript")
      end
    end

    initializer "placer.assets" do |app|
      app.config.assets.precompile += %w[ placer_manifest.js ]
    end
  end
end
