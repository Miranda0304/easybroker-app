# This file is copied to spec/ when you run 'rails generate rspec:install'
require "spec_helper"
ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"

abort("The Rails environment is running in production mode!") if Rails.env.production?

require "rspec/rails"

# Do NOT auto require fixtures since no ActiveRecord is used.
RSpec.configure do |config|
  # Disable fixtures since there's no ActiveRecord
  config.use_transactional_fixtures = false

  # Enable controller/request helpers
  config.infer_spec_type_from_file_location!

  # Clean backtraces
  config.filter_rails_from_backtrace!
end
