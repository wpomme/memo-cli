# frozen_string_literal: true

require_relative '../../helper'

class TestSubCommandParserList < Minitest::Test
  include Memo::Message

  describe '#execute' do
    def setup
      @scp = Memo::SubCommandParser::List.new
    end

    describe 'SubCommandParser::List' do
      it 'Memo::SubCommandParserをインクルードしていること' do
        actual = Memo::SubCommandParser::List.include?(Memo::SubCommandParser)

        _(actual).must_equal(true)
      end

      describe '#execute' do
        it 'listのみの場合は、list: trueを返す' do
          argv = []

          actual = @scp.execute(argv: argv)

          _(actual).must_equal({ 'list' => true })
        end

        it '引数を取る場合は、list:の値にその文字列を返す' do
          argv = %w[foo]

          actual = @scp.execute(argv: argv)

          _(actual).must_equal({ 'list' => 'foo' })
        end

        it '引数が64文字なら、list:の値にその文字列を返す' do
          arg = 'あ' * Memo::SubCommandParser::List::ARGV_SIZE

          actual = @scp.execute(argv: [arg])

          _(actual).must_equal({ 'list' => arg })
        end

        it '引数が65文字なら、エラーメッセージを返す' do
          actual, = capture_io do
            exception = assert_raises(SystemExit) do
              @scp.execute(argv: ['あ' * (Memo::SubCommandParser::List::ARGV_SIZE + 1)])
            end

            _(exception.status).must_equal(2)
          end

          expected = TOO_LONG_ARGS

          _(actual).must_equal(expected)
        end
      end
    end
  end
end
