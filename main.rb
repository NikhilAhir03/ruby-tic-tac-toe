# frozen_string_literal: true

require_relative 'lib/game'

def ask_name(label)
  print "Name for #{label}: "
  name = $stdin.gets.to_s.strip
  name.empty? ? label : name
end

puts 'Tic Tac Toe'
players = [Player.new(ask_name('Player X'), 'X'), Player.new(ask_name('Player O'), 'O')]
begin
  Game.new(players).play
rescue EOFError, Interrupt
  puts "\nGoodbye!"
end
