# Compile Info Macro

This project demonstrates an Elixir macro that prints compile-time information and saves it to a randomly named .ex file.

## Macro Definition

The `CompileInfoMacro` module defines a macro called `print_compile_info/1` that:

1. Collects compile-time information including:
   - Current module name
   - Source file path
   - Line number where the macro is called
   - Compilation timestamp

2. Generates a random filename in the format `compile_info_[random_string].ex`

3. Prints the compile-time information to stdout

4. Saves the information to the randomly named file

## Usage

To use the macro, simply import the `CompileInfoMacro` module and call `print_compile_info/1`:

```elixir
defmodule MyModule do
  import CompileInfoMacro

  print_compile_info(__MODULE__)

  def my_function do
    :ok
  end
end
```

When you compile this code, you'll see output similar to:

```
Compile-time information:
  Module: MyModule
  File: /path/to/my_file.ex
  Line: 4
  Compile time: 2023-01-01T12:00:00.000000Z
  Random filename: compile_info_a1b2c3d4e5f6.ex
Compile-time information saved to: compile_info_a1b2c3d4e5f6.ex
```

And a file with the compile information will be created in the current directory.

## Implementation Details

The macro uses Elixir's `__CALLER__` special form to access compile-time context, and `DateTime.utc_now()` to get the current timestamp. The random filename is generated using `:crypto.strong_rand_bytes/1` to ensure uniqueness.