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
end
