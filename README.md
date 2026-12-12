# Tic Tac Toe

A two-player game of tic-tac-toe played in the terminal, written in Ruby for the
[Tic Tac Toe project](https://www.theodinproject.com/lessons/ruby-tic-tac-toe) in The Odin
Project's Ruby course.

```
 X | 2 | O
---+---+---
 4 | X | 6
---+---+---
 7 | 8 | 9

Ann (X), choose a square 1-9:
```

## How to play

```bash
ruby main.rb
```

Each player enters a name, then they take turns typing the number of a free square. The first
player to get three in a row, column or diagonal wins. If all nine squares fill up first, it is
a draw. Taken squares and anything that is not 1 to 9 are refused.

## How it is built

| File | Job |
| --- | --- |
| `lib/board.rb` | The nine squares, placing marks, finding a winner, drawing the board |
| `lib/player.rb` | A player's name and mark |
| `lib/game.rb` | Turns, reading moves, and announcing the result |
| `main.rb` | Asks for names and starts a game |

`Game` takes its input and output as arguments, so the tests can play whole games with a list
of moves instead of a keyboard.

## Tests

```bash
bundle install
bundle exec rspec
bundle exec rubocop
```

RSpec and RuboCop also run on GitHub Actions after every push.
