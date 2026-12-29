# frozen_string_literal: true

# This class represents the human player(s).
class HumanPlayer
  def initialize(grid, disc)
    @grid = grid
    @disc = disc
    @number_of_discs = 21
  end

  def verify_input(input)
    input.to_i if number?(input) && valid_column?(input)
  end

  def drop_disc(grid, input = $stdin, output = $stdout)
    output.print 'Pick a column to drop your disc in: '

    loop do
      user_input = input.gets.chomp
      verified_column = verify_input(user_input)
      if verified_column && grid.column_has_space?(verified_column)
        grid.update(verified_column, @disc)
        break
      end

      output.puts 'Invalid Input! Input must be a valid number and correspond' \
                  ' to a column with space.'
      output.print 'Try Again: '
    end

    @number_of_discs -= 1
  end

  private

  def number?(input)
    input.match?(/^\d+$/)
  end

  def valid_column?(input)
    input.to_i.between?(0, 6)
  end
end
