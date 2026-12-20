# frozen_string_literal: true

require_relative '../../helper'

class TestSubCommandParserHelp < Minitest::Test
  include Memo::Message
  include Memo::HelpMessage

  describe 'SubCommandParser::Help' do
    def setup
      @scp = Memo::SubCommandParser::Help.new
    end

    describe '#execute' do
      it 'Memo::HelpMessageをインクルードしていること' do
        actual = Memo::SubCommandParser::Help.include?(Memo::HelpMessage)

        _(actual).must_equal(true)
      end

      it 'Memo::SubCommandParserをインクルードしていること' do
        actual = Memo::SubCommandParser::Help.include?(Memo::SubCommandParser)

        _(actual).must_equal(true)
      end

      it '引数がない場合はGENERALを表示して終了する' do
        actual, = capture_io do
          assert_raises(SystemExit) do
            @scp.execute
          end
        end

        _(actual).must_equal(GENERAL)
      end

      it 'helpの後にサブコマンドやそのショートオプションを取る場合は、それに該当するメッセージを表示する' do
        table = Memo::SubCommand::SUB_COMMAND_DISPATCH

        table.keys.flatten.each do |key|
          actual, = capture_io do
            assert_raises(SystemExit) do
              @scp.execute(argv: [key])
            end
          end

          message = Object.const_get("Memo::HelpMessage::#{table[key].upcase}_DETAIL")
          _(actual).must_equal(message)
        end
      end
    end
  end
end
