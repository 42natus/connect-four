# frozen_string_literal: true

require_relative '../lib/grid'
require_relative '../lib/player'

RSpec.describe Player do
  describe '#verify_input' do
    subject(:player_input) { described_class.new(grid, disc) }

    let(:grid) { instance_double(Grid) }

    let(:disc) { " \e[31m●\e[0m " }

    context 'when input corresponds to a valid column' do
      it 'returns input as integer' do
        valid_column = '4'
        verified_input = player_input.verify_input(valid_column)

        expect(verified_input).to eq(4)
      end
    end

    context 'when input is not a number' do
      it 'returns nil' do
        letter = 'i'
        verified_input = player_input.verify_input(letter)

        expect(verified_input).to be_nil
      end
    end

    context 'when input is a number that is too big' do
      it 'returns nil' do
        large_number = '14000605'
        verified_input = player_input.verify_input(large_number)

        expect(verified_input).to be_nil
      end
    end

    context 'when input is a number that is too small' do
      it 'returns nil' do
        small_number = '-4294967296'
        verified_input = player_input.verify_input(small_number)

        expect(verified_input).to be_nil
      end
    end
  end
end
