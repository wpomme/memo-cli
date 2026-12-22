# frozen_string_literal: true

# rake build, install, releaseに必要
require 'bundler/gem_tasks'
# rake testを実行するのに必要
require 'minitest/test_task'
require 'English'

Minitest::TestTask.create :test

task default: :test

namespace :test do
  desc 'ファイルごとにテストする'
  task :file do
    Dir.glob('test/**/test_*.rb').each do |path|
      puts "TEST: #{path}"
      sh "bundle exec ruby -Itest #{path}"
    end
  end
end

desc 'ソースコードのメトリクスを計測する'
task :metrics do
  sh 'bundle exec rubocop -c .rubocop.metrics.yml -a lib/ test/'
end

desc 'rake rubocop -aを実行する'
task :lint do
  sh 'bundle exec rubocop -a lib/ test/ playground/*.rb Rakefile'
end

desc 'rake rubocop -Aを実行する'
task :fix do
  sh 'bundle exec rubocop -A lib/ test/ playground/*.rb Rakefile'
end

desc 'テスト用のモックデータを作成する'
task :mock do
  sh 'bundle exec rake mock:delete_test_data'
  sh 'bundle exec rake mock:create_mock_seeds'
  sh 'bundle exec rake mock:create_test_data'
end

namespace :mock do
  desc 'test/mock_seeds.rbにモックデータを作成する'
  task :create_mock_seeds do
    sh 'ruby ./test/create_mock_seeds.rb'
    sh 'bundle exec rubocop -A test/mock_seeds.rb'
  end

  desc '/var/にテスト用のデータを作成する'
  task :create_test_data do
    require_relative 'test/test_memo_data_creator'
    tdc = TestMemoDataCreator.new
    tdc.create
  end

  desc '/var/のテスト用のデータを削除する'
  task :delete_test_data do
    require_relative 'test/test_memo_data_creator'
    tdc = TestMemoDataCreator.new
    tdc.delete
  end
end

namespace :db do
  desc 'DBにデータを挿入する'
  task :seeds do
    db = Memo::Database.db
    Memo::Database::Setup.new(db).execute
  end

  desc 'DBにテストデータを挿入する'
  task :seeds_test do
    database_path = Memo::Config.target_database(database_filename: 'memo_test.db')
    db = Memo::Database.db(database_path: database_path)
    Memo::Database::Setup.new(db).execute
  end
end
