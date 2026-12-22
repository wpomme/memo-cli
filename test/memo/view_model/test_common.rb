# frozen_string_literal: true

require_relative '../../helper'

class TestViewModelCommon < Minitest::Test
  describe 'Memo::ViewModel' do
    include MemoLifecycleHooks

    def setup
      super
      @vm = Memo::ViewModel
    end

    describe 'Common' do
      it 'Memo::ViewModelモジュールはCOLOR_METHODSのキーと同じ名前のメソッドを返す' do
        actual = @vm::COLOR_METHODS.keys.all? do |meth|
          @vm.method_defined?(meth)
        end

        _(actual).must_equal(true)
      end
    end
  end
end
