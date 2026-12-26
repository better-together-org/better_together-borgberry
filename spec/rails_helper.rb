# frozen_string_literal: true

# Community Engine's own spec setup (dummy app, factories, helpers) comes from the pinned better_together checkout
# that Bundler resolves, so the specs always run against the CE commit in Gemfile.lock. CE's dummy app calls
# Bundler.require, which loads this gem's engine before the app initializes.
better_together_path = Gem.loaded_specs.fetch('better_together').full_gem_path

$LOAD_PATH.unshift(File.expand_path('spec', better_together_path))
require File.expand_path('spec/rails_helper', better_together_path)
require 'better_together/borgberry'

# This gem's factories live under its own spec/factories/, which CE's FactoryBot config never scans. Require them
# directly: FactoryBot.reload would re-derive the file list and can wipe out CE's own factories.
Dir[File.join(__dir__, 'factories', '**', '*.rb')].each { |f| require f }
