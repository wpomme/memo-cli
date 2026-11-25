# frozen_string_literal: true

require_relative '../../helper'

class TestSubCommandParserTags < Minitest::Test
  include Memo::Message
  include Memo::HelpMessage

  describe '#execute' do
    def setup
      @scp = Memo::SubCommandParser::Tags.new
    end

    describe 'SubCommandParser::Tags' do
      it 'Memo::Messageをインクルードしていること' do
        actual = Memo::SubCommandParser::Tags.include?(Memo::HelpMessage)

        _(actual).must_equal(true)
      end

      it 'Memo::SubCommandParserをインクルードしていること' do
        actual = Memo::SubCommandParser::Tags.include?(Memo::SubCommandParser)

        _(actual).must_equal(true)
      end

      describe '#execute' do
        it 'tagsのみの場合は、tags: trueを返す' do
          argv = %w[tags]

          actual = @scp.execute(argv: argv)

          _(actual).must_equal({ 'tags' => true })
        end

        it '特定のオプションを受け取った場合は、それに対応するシンボルを返す' do
          argv = 'tags'
          option_hash = {
            '-e' => :empty,
            '--empty' => :empty,
            '-c' => :count,
            '--count' => :count,
            '-n' => :name,
            '--name' => :name
          }

          args_arr = option_hash.keys.map { |opt| [argv, opt] }

          args_arr.each do |args|
            actual = @scp.execute(argv: args)
            _(actual).must_equal({ argv => option_hash[args.last] })
          end
        end

        it '-h, --helpを受け取った場合は、ヘルプメッセージを出力して正常終了する' do
          argv = 'tags'
          options = ['-h', '--help']

          args = options.map { |opt| [argv, opt] }

          out, = capture_io do
            exception = assert_raises(SystemExit) do
              args.each do |arg|
                actual = @scp.execute(argv: arg)
                _(actual).must_equal({ argv => :name })
              end
            end

            _(exception.status).must_equal(0)
          end

          _(out).wont_be_empty
        end

        it '最初にヘルプを示すオプションを取った場合は、他のオプションを取ってもヘルプメッセージを出力して正常終了する' do
          argv = 'tags'
          options = ['-hn', '--help -n', '-he']

          args = options.map { |opt| [argv, opt] }

          out, = capture_io do
            exception = assert_raises(SystemExit) do
              args.each do |arg|
                actual = @scp.execute(argv: arg)
                _(actual).must_equal({ argv => :name })
              end
            end

            _(exception.status).must_equal(0)
          end

          _(out).wont_be_empty
        end

        it '登録されていないオプションが入力された場合は、エラーメッセージを返す' do
          skip 'TODO: OptionParser::InvalidOptionではなく、Minitestのcommand failedの例外が創出されてしまっている'
          argv = 'tags'
          option = '-z'

          out, = capture_io do
            assert_raises(Exception) do
              @scp.execute(argv: [argv, option])
            end
          end

          _(out).wont_be_empty
        end

        # TODO: 全通りについてテストする
        it 'オプションを同時に指定した場合は、エラーを返す' do
          argv = %w[tags -nc]

          actual, = capture_io do
            exception = assert_raises(SystemExit) do
              @scp.execute(argv: argv)
            end

            _(exception.status).must_equal(2)
          end

          expected = TOO_MANY_OPTIONS.gsub('CLI', 'tags')

          _(actual).must_equal(expected)
        end

        it '引数が二つ以上ある場合は、エラーメッセージを表示する' do
          argv = 'tags'

          actual, = capture_io do
            exception = assert_raises(SystemExit) do
              @scp.execute(argv: [argv, '-n', '-c'])
            end

            _(exception.status).must_equal(2)
          end

          _(actual).wont_be_empty
        end
      end
    end
  end
end
