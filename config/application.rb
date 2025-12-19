require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module Blog
  class Application < Rails::Application
    config.load_defaults 7.0
    config.generators.system_tests = nil
    # Set default timezone for display/input (change to your local timezone if needed)
    # Examples: 'America/New_York', 'Europe/London', 'Asia/Tokyo', etc.
    config.time_zone = 'UTC'  # Change this to your local timezone
    # Store times in UTC in the database
    config.active_record.default_timezone = :utc
  end
end

