defmodule Greeting do
  @moduledoc """
  Модуль с функцией приветствия.
  """

  @doc """
  Возвращает строку приветствия для переданного имени.

  ## Примеры

      iex> Greeting.hello("Мир")
      "Привет, Мир!"

      iex> Greeting.hello(nil)
      "Привет, гость!"

  """
  def hello(name) when is_binary(name) do
    "Привет, #{name}!"
  end

  def hello(_), do: "Привет, гость!"
end
