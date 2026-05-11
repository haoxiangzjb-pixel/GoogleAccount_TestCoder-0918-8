defmodule Greeting do
  @moduledoc """
  Модуль для приветствия пользователей.
  """

  @doc """
  Возвращает строку приветствия для переданного имени.

  ## Примеры

      iex> Greeting.hello("Алексей")
      "Привет, Алексей!"

      iex> Greeting.hello()
      "Привет, гость!"
  """
  def hello(name \\ "гость") do
    "Привет, #{name}!"
  end
end
