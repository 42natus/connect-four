# frozen_string_literal: true

require_relative 'win_checking'

# This class represents the standard 6x7 grid where players will place their
# discs during gameplay.
class Grid
  include WinChecking

  def initialize
    @grid = Array.new(6) { Array.new(7) }
    setup_grid
    @last_move = {row: nil, col: nil}
  end

  def update(column, disc)
    column_index = column - 1

    (0..5).reverse_each do |row_index|
      next unless @grid[row_index][column_index] == ' '

      @grid[row_index][column_index] = disc
      last_move_coordinates(row: row_index, column: column_index)

      break
    end
  end

  def column_has_space?(column)
    column_index = column - 1

    @grid[0][column_index] == ' '
  end

  def four_in_a_row?
    row, col = last_move
    # The check for a 4-in-a-row win starts from 3 columns before and after the
    # place where the last move was made (i.e. the lower and upper bounds).
    # Those bounds shouldn't be lower than the lowest index, i.e. 0, or higher
    # than the largest index on the row, i.e. 6 (by default).
    smallest_column_index = 0
    largest_column_index = @grid[0].length - 1

    lower_column_bound = maximum(col - 3, smallest_column_index) 
    upper_column_bound = minimum(col + 3, largest_column_index)

    horizontal_win?(row, lower_column_bound, upper_column_bound)
  end

  def four_in_a_column?
    row, col = last_move

    vertical_win?(row, col)
  end

  def four_in_a_diagonal?
    row, col = last_move

    largest_row_index = @grid.length - 1
    smallest_column_index = 0
    largest_column_index = @grid[0].length - 1

    lower_column_bound = maximum(col - 3, smallest_column_index)
    upper_row_bound = minimum(row + 3, largest_row_index)
    upper_column_bound = minimum(col + 3, largest_column_index)

    forward_diagonal_win?(@last_move, lower_column_bound, upper_row_bound) ||
    backward_diagonal_win?(@last_move, upper_column_bound, upper_row_bound)
  end

  def reset
    setup_grid
    @last_move[:row] = nil
    @last_move[:col] = nil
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

  def last_move
    [@last_move[:row], @last_move[:col]]
  end

  def maximum(number, lower_bound)
    [number, lower_bound].max
  end

  def minimum(number, upper_bound)
    [number, upper_bound].min
  end
end
