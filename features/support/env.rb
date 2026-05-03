ENV["RAILS_ENV"] ||= "test"

require File.expand_path("../../config/environment", __dir__)
require "cucumber/rails"

ActionController::Base.allow_rescue = false

begin
  DatabaseCleaner.strategy = :transaction
rescue NameError
  raise "You need to add database_cleaner-active_record to the test group in the Gemfile."
end
