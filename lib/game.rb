# frozen_string_literal: true

require_relative 'board'
require_relative 'player'

# Runs one game of tic-tac-toe between two players taking turns at the
# keyboard. Input and output are passed in so the game can be tested.
class Game
  attr_reader :board, :current_player

  def initialize(players, board: Board.new, input: $stdin, output: $stdout)
    @players = players
    @board = board
    @input = input
    @output = output
    @current_player = players.first
  end

  def play
    loop do
      show_board
      take_turn
      break if finished?

      switch_player
    end
    show_board
    announce_result
  end

  def take_turn
    square = ask_for_square
    board.place(square, current_player.mark)
  end

  def ask_for_square
    loop do
      @output.print "#{current_player.name} (#{current_player.mark}), choose a square 1-9: "
      line = @input.gets
      raise EOFError, 'no more input' if line.nil?

      answer = line.strip
      square = answer.match?(/\A\d\z/) ? answer.to_i : nil
      return square if board.available?(square)

      @output.puts 'That square is not available. Try again.'
    end
  end

  def switch_player
    @current_player = @players.find { |player| player != current_player }
  end

  def finished?
    !board.winner.nil? || board.full?
  end

  def result_message
    mark = board.winner
    return "It's a draw!" unless mark

    winner = @players.find { |player| player.mark == mark }
    "#{winner.name} wins!"
  end

  private

  def show_board
    @output.puts "\n#{board}\n\n"
  end

  def announce_result
    @output.puts result_message
  end
end
