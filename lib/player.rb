# frozen_string_literal: true

# This class represents the player(s).
class Player
  def initialize(grid, disc)
    @grid = grid
    @disc = disc
    @number_of_discs = 21
  end

  def verify_input(input)
    input.to_i if number?(input) && valid_column?(input)
  end

  private

  def number?(input)
    input.match?(/^\d+$/)
  end

  def valid_column?(input)
    input.to_i.between?(0, 6)
  end
end
