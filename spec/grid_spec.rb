# frozen_string_literal: true

require_relative '../lib/grid'

RSpec.describe Grid do
  describe '#update' do
    subject(:update_grid) { described_class.new }

    let(:red) { " \e[31m●\e[0m " }

    let(:yellow) { " \e[33m●\e[0m " }

    context 'when given a disc and a column' do
      it 'stores the coordinates where the disc is dropped' do
        chosen_column = 3
        update_grid.update(chosen_column, red)
        coordinates = {row: 5, col: 2}
        last_move = update_grid.instance_variable_get(:@last_move)

        expect(last_move).to eq(coordinates)
      end
    end

    context 'when given a disc and an empty column' do
      it 'drops the disc at the end of the column' do
        empty_column = 3
        red_disc_update = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', red, ' ', ' ', ' ', ' ']
        ]
        game_grid = update_grid.instance_variable_get(:@grid)

        expect { update_grid.update(empty_column, red) }
          .to change { game_grid }.to(red_disc_update)
      end
    end

    context 'when given a disc and an occupied column' do
      before do
        occupied_grid = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', red, ' ', ' ', ' ']
        ]
        update_grid.instance_variable_set(:@grid, occupied_grid)
      end

      it 'drops the disc in the lowest empty space in the column' do
        occupied_column = 4
        yellow_disc_update = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', yellow, ' ', ' ', ' '],
          [' ', ' ', ' ', red, ' ', ' ', ' ']
        ]
        game_grid = update_grid.instance_variable_get(:@grid)

        expect { update_grid.update(occupied_column, yellow) }
          .to change { game_grid }.to(yellow_disc_update)
      end
    end
  end

  describe '#four-in-a-row?' do
    subject(:grid_rows_check) { described_class.new }

    let(:red) { " \e[31m●\e[0m " }

    let(:yellow) { " \e[33m●\e[0m " }

    context 'when 4 matching discs are arranged in a row' do
      before do
        row_connection = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', yellow, ' ', ' '],
          [' ', red, yellow, red, red, ' ', ' '],
          [' ', red, yellow, yellow, red, ' ', ' '],
          [' ', yellow, red, red, red, red, ' '],
          [' ', yellow, yellow, red, yellow, yellow, ' ']

        ]
        grid_rows_check.instance_variable_set(:@grid, row_connection)

        row_winning_move = {row: 4, col: 5}
        grid_rows_check.instance_variable_set(:@last_move, row_winning_move)
      end

      it 'returns true' do
        expect(grid_rows_check.four_in_a_row?).to be true
      end
    end

    context 'when no 4 matching discs are aligned' do
      before do
        no_connection = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', yellow, ' ', ' ', ' '],
          [' ', red, red, red, yellow, ' ', ' '],
          [' ', yellow, yellow, red, yellow, ' ', ' ']
        ]
        grid_rows_check.instance_variable_set(:@grid, no_connection)

        last_move = {row: 3, col: 3}
        grid_rows_check.instance_variable_set(:@last_move, last_move)
      end

      it 'returns false' do
        expect(grid_rows_check.four_in_a_row?).to be false
      end
    end

    context 'when there are 4 matching discs arranged vertically' do
      before do
        column_connection = [
          [' ', ' ', yellow, ' ', ' ', ' ', ' '],
          [' ', ' ', yellow, ' ', yellow, ' ', ' '],
          [' ', red, yellow, red, red, ' ', ' '],
          [' ', red, yellow, yellow, red, ' ', ' '],
          [' ', yellow, red, red, red, ' ', ' '],
          [' ', yellow, yellow, red, yellow, red, ' ']
        ]
        column_winning_move = {row: 0, col: 2}
        grid_rows_check.instance_variable_set(:@grid, column_connection)
        grid_rows_check.instance_variable_set(:@last_move, column_winning_move)
      end

      it 'returns false' do
        expect(grid_rows_check.four_in_a_row?).to be false
      end
    end

    context 'when there are 4 matching discs arranged diagonally' do
      before do
        diagonal_connection = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', red, red, ' ', ' '],
          [' ', ' ', ' ', yellow, red, ' ', yellow],
          [' ', ' ', ' ', yellow, yellow, yellow, red],
          [' ', ' ', ' ', red, yellow, red, yellow],
          [' ', ' ', ' ', yellow, red, red, yellow]
        ]
        diagonal_winning_move = {row: 2, col: 6}
        grid_rows_check.instance_variable_set(:@grid, diagonal_connection)
        grid_rows_check.instance_variable_set(:@last_move, diagonal_winning_move)
      end

      it 'returns false' do
        expect(grid_rows_check.four_in_a_row?).to be false
      end
    end
  end

  describe '#four-in-a-column?' do
    subject(:grid_columns_check) { described_class.new }

    let(:red) { " \e[31m●\e[0m " }

    let(:yellow) { " \e[33m●\e[0m " }

    context 'when 4 matching discs are arranged in a column' do
      before do
        column_connection = [
          [' ', ' ', yellow, ' ', ' ', ' ', ' '],
          [' ', ' ', yellow, ' ', yellow, ' ', ' '],
          [' ', red, yellow, red, red, ' ', ' '],
          [' ', red, yellow, yellow, red, ' ', ' '],
          [' ', yellow, red, red, red, ' ', ' '],
          [' ', yellow, yellow, red, yellow, red, ' ']
        ]
        column_winning_move = {row: 0, col: 2}
        grid_columns_check.instance_variable_set(:@grid, column_connection)
        grid_columns_check.instance_variable_set(:@last_move, column_winning_move)
      end

      it 'returns true' do
        expect(grid_columns_check.four_in_a_column?).to be true
      end
    end

    context 'when no 4 matching discs are aligned' do
      before do
        no_connection = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', yellow, ' ', ' ', ' '],
          [' ', red, red, red, yellow, ' ', ' '],
          [' ', yellow, yellow, red, yellow, ' ', ' ']
        ]
        last_move = {row: 3, col: 3}
        grid_columns_check.instance_variable_set(:@grid, no_connection)
        grid_columns_check.instance_variable_set(:@last_move, last_move)
      end

      it 'returns false' do
        expect(grid_columns_check.four_in_a_column?).to be false
      end
    end

    context 'when there are 4 matching discs arranged horizontally' do
      before do
        row_connection = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', ' ', yellow, ' ', ' '],
          [' ', red, yellow, red, red, ' ', ' '],
          [' ', red, yellow, yellow, red, ' ', ' '],
          [' ', yellow, red, red, red, red, ' '],
          [' ', yellow, yellow, red, yellow, yellow, ' ']
        ]
        row_winning_move = {row: 4, col: 5}
        grid_columns_check.instance_variable_set(:@grid, row_connection)
        grid_columns_check.instance_variable_set(:@last_move, row_winning_move)
      end

      it 'returns false' do
        expect(grid_columns_check.four_in_a_column?).to be false
      end
    end

    context 'when there are 4 matching discs arranged diagonally' do
      before do
        diagonal_connection = [
          [' ', ' ', ' ', ' ', ' ', ' ', ' '],
          [' ', ' ', ' ', red, red, ' ', ' '],
          [' ', ' ', ' ', yellow, red, ' ', yellow],
          [' ', ' ', ' ', yellow, yellow, yellow, red],
          [' ', ' ', ' ', red, yellow, red, yellow],
          [' ', ' ', ' ', yellow, red, red, yellow]
        ]
        diagonal_winning_move = {row: 2, col: 6}
        grid_columns_check.instance_variable_set(:@grid, diagonal_connection)
        grid_columns_check.instance_variable_set(:@last_move, diagonal_winning_move)
      end

      it 'returns false' do
        expect(grid_columns_check.four_in_a_column?).to be false
      end
    end
  end
end
