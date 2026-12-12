# frozen_string_literal: true

require_relative '../lib/board'

RSpec.describe Board do
  subject(:board) { described_class.new }

  describe '#place' do
    it 'puts a mark on an empty square' do
      expect(board.place(5, 'X')).to be true
      expect(board.available?(5)).to be false
    end

    it 'refuses a square that is already taken' do
      board.place(5, 'X')
      expect(board.place(5, 'O')).to be false
    end

    it 'refuses squares outside 1 to 9' do
      expect(board.place(0, 'X')).to be false
      expect(board.place(10, 'X')).to be false
    end
  end

  describe '#winner' do
    it 'is nil on an empty board' do
      expect(board.winner).to be_nil
    end

    it 'finds a row' do
      [1, 2, 3].each { |square| board.place(square, 'X') }
      expect(board.winner).to eq('X')
    end

    it 'finds a column' do
      [2, 5, 8].each { |square| board.place(square, 'O') }
      expect(board.winner).to eq('O')
    end

    it 'finds a diagonal' do
      [3, 5, 7].each { |square| board.place(square, 'X') }
      expect(board.winner).to eq('X')
    end

    it 'does not count a line with mixed marks' do
      board.place(1, 'X')
      board.place(2, 'O')
      board.place(3, 'X')
      expect(board.winner).to be_nil
    end
  end

  describe '#full?' do
    it 'is true once all nine squares are used' do
      %w[X O X X O O O X X].each_with_index { |mark, index| board.place(index + 1, mark) }
      expect(board).to be_full
    end

    it 'is false while a square is empty' do
      board.place(1, 'X')
      expect(board).not_to be_full
    end
  end

  describe '#to_s' do
    it 'shows square numbers for empty squares and marks for used ones' do
      board.place(1, 'X')
      expect(board.to_s.lines.first).to eq(" X | 2 | 3 \n")
    end
  end
end
