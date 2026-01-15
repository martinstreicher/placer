module Placer
  class GemfileAnalyzer
    class << self
      def parse(lockfile_content)
        parser = Bundler::LockfileParser.new(lockfile_content)
        parser.specs.map do |spec|
          {
            name: spec.name,
            version: spec.version.to_s
          }
        end
      end
    end
  end
end
