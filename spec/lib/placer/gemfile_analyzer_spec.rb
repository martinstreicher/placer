require "rails_helper"

RSpec.describe Placer::GemfileAnalyzer do
  describe ".parse" do
    let(:lockfile_content) do
      <<~LOCKFILE
        GEM
          remote: https://rubygems.org/
          specs:
            actioncable (7.1.3.2)
              actionpack (= 7.1.3.2)
              activesupport (= 7.1.3.2)
              nio4r (~> 2.0)
              websocket-driver (>= 0.6.1)
            actionmailbox (7.1.3.2)
              actionpack (= 7.1.3.2)
              activejob (= 7.1.3.2)
              activerecord (= 7.1.3.2)
              activestorage (= 7.1.3.2)
              activesupport (= 7.1.3.2)
              mail (>= 2.7.1)
              net-imap
              net-pop
              net-smtp

        PLATFORMS
          arm64-darwin-23

        DEPENDENCIES
          actioncable
          actionmailbox
          rails (~> 7.1.3)

        BUNDLED WITH
           2.5.6
      LOCKFILE
    end

    it "parses gems and versions from lockfile content" do
      result = described_class.parse(lockfile_content)

      expect(result).to include(
        { name: "actioncable", version: "7.1.3.2" },
        { name: "actionmailbox", version: "7.1.3.2" }
      )
    end
  end
end
