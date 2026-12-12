# frozen_string_literal: true

require 'stringio'
require_relative '../lib/game'

RSpec.describe Game do
  let(:players) { [Player.new('Ann', 'X'), Player.new('Bob', 'O')] }
  let(:output) { StringIO.new }

  def game_with(moves)
    described_class.new(players, input: StringIO.new(moves.join("\n")), output: output)
  end

  describe '#ask_for_square' do
    it 'asks again until it gets a free square' do
      game = game_with(%w[abc 12 0 4])
      expect(game.ask_for_square).to eq(4)
      expect(output.string.scan('That square is not available').size).to eq(3)
    end

    it 'stops with EOFError when the input runs out' do
      game = game_with([])
      expect { game.ask_for_square }.to raise_error(EOFError)
    end
  end

  describe '#switch_player' do
    it 'alternates between the two players' do
      game = game_with([])
      expect { game.switch_player }.to change(game, :current_player).from(players[0]).to(players[1])
    end
  end

  describe '#play' do
    it 'declares the first player who gets three in a row' do
      game = game_with(%w[1 4 2 5 3])
      game.play
      expect(output.string).to end_with("Ann wins!\n")
    end

    it 'declares a draw when the board fills up' do
      game = game_with(%w[1 2 3 5 4 6 8 7 9])
      game.play
      expect(output.string).to end_with("It's a draw!\n")
    end

    it 'lets the second player win too' do
      game = game_with(%w[1 3 2 5 9 7])
      game.play
      expect(game.result_message).to eq('Bob wins!')
    end
  end
end
