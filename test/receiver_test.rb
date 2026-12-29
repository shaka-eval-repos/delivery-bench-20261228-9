# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/receiver'

class ReceiverTest < Minitest::Test
  def test_delivers_complete_records_while_buffering_the_next
    ids = []
    receiver = Receiver.new { |id| ids << id }

    receiver.receive(%({"id":"a"}\n{"id":"b"}\n{"id":))
    assert_equal %w[a b], ids

    receiver.receive(%("c"}\n{"id":"d"}\n))
    assert_equal %w[a b c d], ids
  end
end
