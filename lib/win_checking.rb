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
end