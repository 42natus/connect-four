# frozen_string_literal: true

# This module contains helper methods for `Grid` to check for whether or not a
# player has formed a horizontal, vertical, or diagonal line of 4 of their
# tokens in a standard 6x7 grid game.
module WinChecking
  def horizontal_win?(row, lowerBound, upperBound)
    for col in (lowerBound..upperBound)
      disc = @grid[row][col]

      four_in_a_row = [
        @grid[row][col],
        @grid[row][col + 1],
        @grid[row][col + 2],
        @grid[row][col + 3]
      ]

      return true if four_in_a_row.all?(disc) && disc != ' '
    end

    false
  end

  def vertical_win?(row, col)
    if row < 2 # only way there's space for four discs
      disc = @grid[row][col]

      four_in_a_column = [
        @grid[row][col],
        @grid[row + 1][col],
        @grid[row + 2][col],
        @grid[row + 3][col]
      ]

      return true if four_in_a_column.all?(disc)
    end

    false
  end

  def forward_diagonal_win?(coordinates, lower_column_bound, upper_row_bound)
    row = coordinates[:row]
    col = coordinates[:col]

    distance_from_last_row = upper_row_bound - row
    distance_from_first_column = col - lower_column_bound
    furthest_diagonal_space = [distance_from_last_row, distance_from_first_column].min

    while furthest_diagonal_space >= 0
      return true if forward_match?(row, col, furthest_diagonal_space)
      furthest_diagonal_space -= 1
    end

    false
  end

  def backward_diagonal_win?(coordinates, upper_column_bound, upper_row_bound)
    row = coordinates[:row]
    col = coordinates[:col]

    distance_from_last_row = upper_row_bound - row
    distance_from_last_column = upper_column_bound - col
    furthest_diagonal_space = [distance_from_last_row, distance_from_last_column].min

    while furthest_diagonal_space >= 0
      return true if backward_match?(row, col, furthest_diagonal_space)
      furthest_diagonal_space -= 1
    end

    false
  end

  def forward_match?(row, col, diagonal_start)
    base_row = row + diagonal_start
    base_col = col - diagonal_start

    disc = @grid[base_row][base_col]

    if base_row > 2 && base_col <= 3
      four_in_a_diagonal = [
        @grid[base_row][base_col],
        @grid[base_row - 1][base_col + 1],
        @grid[base_row - 2][base_col + 2],
        @grid[base_row - 3][base_col + 3]
      ]

      return true if four_in_a_diagonal.all?(disc)
    end
  end

  def backward_match?(row, col, diagonal_start)
    base_row = row + diagonal_start
    base_col = col + diagonal_start

    disc = @grid[base_row][base_col]

    if base_row > 2 && base_col >= 3
      four_in_a_diagonal = [
        @grid[base_row][base_col],
        @grid[base_row - 1][base_col - 1],
        @grid[base_row - 2][base_col - 2],
        @grid[base_row - 3][base_col - 3]
      ]

      return true if four_in_a_diagonal.all?(disc)
    end
  end
end
