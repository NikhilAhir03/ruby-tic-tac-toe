# frozen_string_literal: true

# A 3x3 tic-tac-toe board. Squares are numbered 1 to 9, left to right and top
# to bottom, which is also how players choose where to play.
class Board
  LINES = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6]
  ].freeze

  def initialize
    @squares = Array.new(9)
  end

  def place(square, mark)
    return false unless available?(square)

    @squares[square - 1] = mark
    true
  end

  def available?(square)
    square.is_a?(Integer) && square.between?(1, 9) && @squares[square - 1].nil?
  end

  def winner
    LINES.each do |line|
      marks = line.map { |index| @squares[index] }
      return marks.first if marks.first && marks.uniq.size == 1
    end
    nil
  end

  def full?
    @squares.none?(&:nil?)
  end

  def to_s
    rows = @squares.each_slice(3).with_index.map do |row, row_index|
      row.map.with_index { |mark, col| " #{mark || ((row_index * 3) + col + 1)} " }.join('|')
    end
    rows.join("\n---+---+---\n")
  end
end
