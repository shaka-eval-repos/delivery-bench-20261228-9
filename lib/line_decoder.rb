# frozen_string_literal: true

require 'json'

# Decodes newline-delimited JSON as chunks arrive.
class LineDecoder
  def initialize
    @pending = +''
  end

  def feed(chunk)
    @pending << chunk
    lines = @pending.split("\n", -1)
    @pending = lines.pop

    lines.map { |line| JSON.parse(line) }
  end
end
