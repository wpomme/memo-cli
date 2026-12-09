# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'memo'

module MemoTestDirs
  def self.mock_target_dir
    File.join(File.expand_path('../', __dir__), '/mock-data/')
  end

  def self.build_target_dir_hash
    this_repo_dir = File.expand_path('../', __dir__)
    mock_target_dirs = [mock_target_dir].concat(Memo::Config.target_dirs)
    mock_target_dirs.map.with_index(1).to_h do |target_dir, index|
      basename = File.basename(target_dir)
      [target_dir, File.join(this_repo_dir, '/var/', "test#{index}-#{basename}")]
    end
  end
end
