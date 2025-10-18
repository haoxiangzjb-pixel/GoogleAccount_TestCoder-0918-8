defmodule CompileTimeDemoTest do
  use ExUnit.Case
  doctest CompileTimeDemo

  test "greets the world" do
    assert CompileTimeDemo.hello() == :world
  end
end
