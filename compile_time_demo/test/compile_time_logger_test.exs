defmodule CompileTimeLoggerTest do
  use ExUnit.Case
  doctest CompileTimeDemo
  require CompileTimeLogger

  test "macro works at compile time and runtime" do
    CompileTimeLogger.log_compile_time_info("Testing the macro")
    assert CompileTimeDemo.hello() == :world
    assert CompileTimeDemo.test() == :test
  end
end