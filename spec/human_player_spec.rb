# frozen_string_literal: true

require 'stringio'
require_relative '../lib/grid'
require_relative '../lib/human_player'

RSpec.describe HumanPlayer do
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

  describe '#drop_disc' do
    subject(:player_drop) { described_class.new(grid, disc) }
    let(:grid) { instance_double(Grid) }
    let(:disc) { " \e[31m●\e[0m " }

    context 'when input is a column with space' do
      let(:valid_input) { '5' }
      let(:controlled) { StringIO.new(valid_input + "\n") }
      let(:redirected) { StringIO.new }

      before do
        allow(grid).to receive(:column_has_space?).and_return(true)
        allow(grid).to receive(:update).with(instance_of(Integer), disc)
      end
      
      it 'calls #column_has_space? on grid once' do
        player_drop.drop_disc(grid, input = controlled, output = redirected)
        expect(grid).to have_received(:column_has_space?).once
      end

      it 'calls #update on grid once' do
        player_drop.drop_disc(grid, input = controlled, output = redirected)
        extracted_column = 5
        expect(grid).to have_received(:update).with(extracted_column, disc).once
      end
    end

    context 'when input is a full column, then a column with space' do
      let(:full_then_empty) { ['2', '4'] }
      let(:controlled) { StringIO.new(full_then_empty.join("\n") + "\n") }
      let(:redirected) { StringIO.new }

      before do
        allow(grid).to receive(:column_has_space?).and_return(false, true)
        allow(grid).to receive(:update).with(instance_of(Integer), disc)
      end

      it 'calls #column_has_space? on grid twice' do
        player_drop.drop_disc(grid, input = controlled, output = redirected)
        expect(grid).to have_received(:column_has_space?).twice
      end

      it 'calls #update on grid once' do
        player_drop.drop_disc(grid, input = controlled, output = redirected)
        extracted_column = 4
        expect(grid).to have_received(:update).with(extracted_column, disc).once
      end
    end

    context 'when input is a letter, then a large number, then a valid column' do
      let(:letter_large_valid) { ['a', '426', '3'] }
      let(:controlled) { StringIO.new(letter_large_valid.join("\n") + "\n") }
      let(:redirected) { StringIO.new }

      before do
        allow(grid).to receive(:column_has_space?).and_return(true)
        allow(grid).to receive(:update).with(instance_of(Integer), disc)
      end

      it 'calls #column_has_space? on grid once' do
        player_drop.drop_disc(grid, input = controlled, output = redirected)
        expect(grid).to have_received(:column_has_space?).once
      end

      it 'calls #update on grid once' do
        player_drop.drop_disc(grid, input = controlled, output = redirected)
        extracted_column = 3
        expect(grid).to have_received(:update).with(extracted_column, disc).once
      end
    end

    context 'when a valid move has been made' do
      let(:valid_input) { '3' }
      let(:controlled_input) { StringIO.new(valid_input + "\n") }
      let(:redirected_output) { StringIO.new }

      before do
        allow(grid).to receive(:column_has_space?).and_return(true)
        allow(grid).to receive(:update).with(instance_of(Integer), disc)
      end
      it 'reduces player\'s number of discs left' do
        expect { player_drop.drop_disc(grid, controlled_input, redirected_output) }
          .to change { player_drop.instance_variable_get(:@number_of_discs) }
          .by(-1)
      end
    end
  end
end
