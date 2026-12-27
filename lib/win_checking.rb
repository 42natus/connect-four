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
end
