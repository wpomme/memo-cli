# frozen_string_literal: true

class TestCommand < Minitest::Test
  describe 'Command' do
    describe '#execute' do
      it 'dirsを受け取ったら、Memo::View::Dirs#executeを呼び出すこと' do
        cmd = Memo::Command.new

        calls = []
        fake_dirs = Object.new
        fake_dirs.define_singleton_method(:execute) { |**_| calls << true }

        Memo::View::Dirs.stub(:new, fake_dirs) do
          capture_io do
            cmd.execute(['dirs'])
          end
        end

        _(calls.size).must_equal(1)
      end
    end
  end
end
