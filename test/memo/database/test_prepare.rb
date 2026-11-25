# frozen_string_literal: true

require_relative '../../helper'

class TestPrepare < Minitest::Test
  include MemoDBTestLifecycleHooks

  describe('#execute') do
    it('dbがブロックを受け取った場合の動作') do
      skip 'TODO: DBへの接続が接続され、多重にならないことを確認する'
      Memo::Database::Prepare.execute(database_path: @database_path) do |conn|
        expected_object = Sequel::SQLite::Database

        _(conn).must_be_instance_of(expected_object)
      end
    end

    it('dbがブロックを受け取らなかった場合の動作') do
      skip 'TODO: DBへの接続が接続され、多重にならないことを確認する'
    end
  end
end
