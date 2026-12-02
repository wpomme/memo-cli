# frozen_string_literal: true

class TestCommand < Minitest::Test
  describe 'Command' do
    describe '#execute' do
      it 'サブコマンドを受け取ったら、Memo::View::{sub_command}#executeを呼び出すこと' do
        cmd = Memo::Command.new
        # Viewを持たないHelpは除く
        target_cmds = Memo::SubCommand::SUB_COMMAND_DISPATCH.keys.filter { |c| c == 'Help' }

        target_cmds.each do |target_cmd|
          calls = []
          spy_meth = Object.new
          spy_meth.define_singleton_method(:execute) { |**_| calls << true }

          klass = Object.const_get("Memo::View::#{target_cmd}")
          klass.stub(:new, spy_meth) do
            capture_io do
              cmd.execute([target_cmd.downcase])
            end
          end

          _(calls.size).must_equal(1)
        end
      end
    end
  end
end
