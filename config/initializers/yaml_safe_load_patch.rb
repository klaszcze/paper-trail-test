module PaperTrail
  module Serializers
    module YAML
      def self.load(string)
        ::YAML.safe_load(
          string,
          permitted_classes: [Time, Date, ActiveSupport::TimeWithZone, ActiveSupport::TimeZone, Symbol],
          aliases: true
        )
      end
    end
  end
end
