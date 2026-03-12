source "https://rubygems.org"

gem "rails", "~> 7.2.2"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"
gem "tzinfo-data", platforms: %i[ windows jruby ]
gem "bootsnap", require: false
gem "dotenv-rails"
gem "prism", "1.3.0"
gem "tailwindcss-rails", "~> 3.3.1"
gem 'devise', '~> 4.9', '>= 4.9.4'
gem 'rails_admin'
gem "sprockets-rails", "~> 3.5"
group :development, :test do
  gem "debug", platforms: %i[mri windows]
  gem "brakeman", require: false
  gem "rubocop"
  gem "rubocop-performance"
  gem "rubocop-rails"
  gem "rubocop-rspec"
  gem "rubocop-rails-omakase", require: false
  gem "rspec-rails"
  gem "factory_bot_rails"
end

group :development do
  gem "web-console"

  # Add speed badges [https://github.com/MiniProfiler/rack-mini-profiler]
  # gem "rack-mini-profiler"

  # Speed up commands on slow machines / big apps [https://github.com/rails/spring]
  # gem "spring"

  # HTML builder
  gem "htmlbeautifier"

  # Language server protocol support
  gem "ruby-lsp"

  # Email preview tool
  gem "letter_opener_web", "~> 3.0"

  # Better error pages
  gem "better_errors"

  # Debugging tool
  gem "binding_of_caller"

  # Faker for testing [https://github.com/faker-ruby/faker]
  gem "faker", require: false

  # N+1 query detection
  gem 'bullet'
end

group :test do
  # Browser automation
  gem "launchy"

  # RSpec matchers
  gem "shoulda-matchers"
end
