# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'memo'
require_relative 'mock_seeds'
require_relative 'dirs_helper'

require 'minitest/autorun'
require 'minitest/spec'
require 'minitest/expectations'
require 'minitest/mock'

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
