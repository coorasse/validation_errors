# frozen_string_literal: true

require "minitest/autorun"
require "open3"
require "rbconfig"

class TestLazyLoading < Minitest::Test
  def test_that_requiring_the_gem_does_not_load_active_record_base
    script = 'require "validation_errors"; print ActiveRecord.autoload?(:Base) ? "lazy" : "loaded"'
    output, status = Open3.capture2e(RbConfig.ruby, "-I", File.expand_path("../lib", __dir__), "-e", script)

    assert status.success?, output
    assert_equal "lazy", output
  end
end
