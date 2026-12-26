# frozen_string_literal: true

# This class represents the standard 6x7 grid where players will place their
# discs during gameplay.
class Grid
  def initialize
    @grid = Array.new(6) { Array.new(7) }
    setup_grid
    @last_move = {row: nil, col: nil}
  end

  def update(column, disc)
    column_index = column - 1

    (0..5).reverse_each do |row|
      next unless @grid[row][column_index] == ' '

      @grid[row][column_index] = disc
      last_move_coordinates(row: row, column: column_index)

      break
    end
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

  def last_move_coordinates(row:, column:)
    @last_move[:row] = row
    @last_move[:col] = column
  end
end
