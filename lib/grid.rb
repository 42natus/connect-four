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

  def four_in_a_row?
    row = @last_move[:row]
    col = @last_move[:col]
    lower_column_bound = minimum(col)
    upper_column_bound = maximum(col)

    horizontal_win?(row, lower_column_bound, upper_column_bound)
  end

  def four_in_a_column?
    row = @last_move[:row]
    col = @last_move[:col]

    vertical_win?(row, col)
  end

  def four_in_a_diagonal?
    row = @last_move[:row]
    col = @last_move[:col]
    lower_column_bound = minimum(col)
    upper_row_bound = [row + 3, @grid.length - 1].min
    upper_column_bound = maximum(col)

    forward_diagonal_win?(@last_move, lower_column_bound, upper_row_bound) ||
    backward_diagonal_win?(@last_move, upper_column_bound, upper_row_bound)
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

  def minimum(number)
    first_column_index = 0
    min_column_value = number - 3

    [min_column_value, first_column_index].max
  end

  def maximum(number)
    last_column_index = @grid[0].length - 1
    max_column_value = number + 3

    [max_column_value, last_column_index].min
  end
end
