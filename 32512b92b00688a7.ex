defmodule RandomGreeting do
  @moduledoc """
  A module with greeting functions, saved with a random filename.
  """

  @doc """
  Greets a specific person.
  """
  def hello(name) do
    "Greetings, #{name}! This module has a randomly generated filename."
  end

  @doc """
  Provides a general greeting.
  """
  def hello do
    "Greetings! This module has a randomly generated filename."
  end
end

# Example usage:
IO.puts(RandomGreeting.hello("Elixir Developer"))
IO.puts(RandomGreeting.hello())