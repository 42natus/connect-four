# frozen_string_literal: true

# This class represents the standard 6x7 grid where players will place their
# discs during gameplay.
class Grid
  def initialize
    @grid = Array.new(6) { Array.new(7) }
    setup_grid
  end

  private

  def setup_grid
    empty = ' '

    @grid.map! do |line|
      line.map! do |space|
        space = empty
      end
    end
  end
end
