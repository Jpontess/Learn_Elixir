defmodule Guess do
    use Application

  def start(_,_)do
    run()
    {:ok, self()}
  end

def run() do
    IO.puts("Let's play guess the number")
    IO.gets("Pick a Difficult level (1,2,3): ")
    |> parse_Input()
    |> picked_num()
    |> play()
  end

  def play(picked_num)do
    IO.gets(" I have my number. What is your guess?")
    |> parse_Input()
    |> guess(picked_num, 1)
  end

  def picked_num(level) do
    level
    |> get_range()
    |> Enum.random()
  end

  def guess(usr_guess, picked_num, count) when usr_guess > picked_num do
    IO.gets("Too high. Guess again:")
    |> parse_Input()
    |> guess(picked_num, count + 1)
  end

  def guess(usr_guess, picked_num, count) when usr_guess < picked_num do
    IO.gets("Too low. Guess again:")
    |> parse_Input()
    |> guess(picked_num, count + 1)
  end

  def guess(_usr_guess, _picked_num, count) do
    IO.puts("You got it, #{count} guess")
    show_score(count)
  end

  def show_score(guesses) when
  guesses > 6 do
    IO.puts("Better luck next time")
  end

  def show_score(guesses) do
   {_,msg} = %{1..1 => "You're a mind rider!",
          2..4 => "Most impresive",
          3..6 => "You can do better than that"}
          |> Enum.find(fn {range, _} ->
            Enum.member?(range,guesses)
          end)
          IO.puts(msg)
  end

  def parse_Input(:error)do
   IO.puts("Invalid level")
    run()
  end

  def parse_Input({num, _}), do: num

    def parse_Input(data)do
      data
      |> Integer.parse()
      |> parse_Input()
    end

  def get_range (level) do

    case level do
      1 -> 1..10
      2 -> 1..100
      3 -> 1..1000
      _ -> IO.puts("Invalid level!!")
        run()
    end

  end

end
