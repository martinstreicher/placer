require_relative "lib/placer/version"

Gem::Specification.new do |spec|
  spec.authors     = [ "Martin Streicher (Simple Thread)" ]
  spec.description = "A mountable Rails engine to help maintain project Gemfiles using Stimulus and Turbo."
  spec.email       = [ "martin.streicher@simplethread.com" ]
  spec.homepage    = "https://example.com"
  spec.license     = "MIT"
  spec.name        = "placer"
  spec.summary     = "Gemfile maintenance engine."
  spec.version     = Placer::VERSION

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  # spec.metadata["allowed_push_host"] = "TODO: Set to 'http://mygemserver.com'"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/example/placer"
  spec.metadata["changelog_uri"] = "https://github.com/example/placer/CHANGELOG.md"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 8.1.2"
  spec.add_dependency "importmap-rails"
  spec.add_dependency "turbo-rails"
  spec.add_dependency "stimulus-rails"
  spec.add_dependency "sqlite3"

  spec.add_development_dependency "rspec-rails"
  spec.add_development_dependency "rubocop-rails-omakase"
  spec.add_development_dependency "rubocop-rspec"
  spec.add_development_dependency "rubocop-ordered_methods"
  spec.add_development_dependency "rubocop-factory_bot"
  spec.add_development_dependency "rubocop-performance"
end
