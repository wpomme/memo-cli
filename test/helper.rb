# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'memo'
require_relative 'mock_seeds'
require_relative 'dirs_helper'

require 'minitest/autorun'
require 'minitest/spec'
require 'minitest/expectations'
require 'minitest/mock'

module MemoDBTestLifecycleHooks
  def setup
    super
    test_database_filename = 'memo_test.db'
    @test_database_path = Memo::Config.target_database(database_filename: test_database_filename)
    @db = Memo::Database.db(database_path: @test_database_path)
    Memo::Database::Setup.new(@db).prepare
  end

  # def teardown
  #   puts "#{name}: #{Sequel::DATABASES.size}" unless Sequel::DATABASES.empty?
  #   super
  # end

  def total_tag_size
    tag_size_by_filename = Memo::FileLoader.new.absolute_filename_to_tags.transform_values(&:size)
    tag_size_by_filename.values.inject(:+)
  end
end

module MemoLifecycleHooks
  def setup
    super
    @target_dir_hash = MemoTestDirs.build_target_dir_hash

    @orig_target_dirs = @target_dir_hash.keys
    @test_target_dirs = @target_dir_hash.values

    @test_mock_target_dir = @target_dir_hash[MemoTestDirs.mock_target_dir]
    @test_mock_dir = 'mock-dir/'
    @mock_filename = 'mock-file'
    @mock_duplicated_filename = 'mock-dup-file'
  end
end
