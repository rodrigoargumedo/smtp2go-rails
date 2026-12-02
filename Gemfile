source 'https://rubygems.org'

# Declare your gem's dependencies in smtp2go-rails.gemspec.
# Bundler will treat runtime dependencies like base dependencies, and
# development dependencies will be added by default to the :development group.
gemspec

# smtp2go 1.0 (send_email) is not on RubyGems yet; use the fork until it is released.
gem 'smtp2go', git: 'https://github.com/rodrigoargumedo/smtp2go-ruby'

# Declare any dependencies that are still in development here instead of in
# your gemspec. These might include edge Rails or gems from your path or
# Git. Remember to move these dependencies to your gemspec before releasing
# your gem to rubygems.org.

# To use a debugger
# gem 'byebug', group: [:development, :test]

# Lets CI test against a specific Rails version, e.g. RAILS_VERSION=8.1
if ENV['RAILS_VERSION']
  gem 'rails', "~> #{ENV['RAILS_VERSION']}.0"
end
