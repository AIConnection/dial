defmodule Dial.CompileTest do
  use ExUnit.Case

  # Test only aritmetic example

  @tag :skip
  test "aritmetic lexer string to tokens" do
    code = ~c"1+2*3"
    expected_tokens = [{:number, 1, 1}, {:+, 1}, {:number, 1, 2}, {:*, 1}, {:number, 1, 3}]

    test_lexer(:lexer_aritmetic, code, expected_tokens)
  end

  @tag :skip
  test "aritmetic parser string to AST" do
    {:ok, tokens, _} = :lexer_aritmetic.string(~c"1+2*3")
    expected_ast = {:plus, {:number, 1, 1}, {:mult, {:number, 1, 2}, {:number, 1, 3}}}

    test_parser(:parser_aritmetic, tokens, expected_ast)
  end

  @tag :skip
  test "aritmetic interpreter aritmetic code" do
    {:ok, tokens, _} = :lexer_aritmetic.string(~c"1+2*3")
    {:ok, ast} = :parser_aritmetic.parse(tokens)

    result = Dial.Interpreter.Aritmetic.eval(ast, %{})
    assert result == 7
  end

  defp test_lexer(mod, code, expected, inspect \\ false) do
    {:ok, tokens, _} = mod.string(code)

    if inspect, do: IO.inspect(tokens, label: ">>> #{to_string(mod)}")

    assert tokens == expected
  end

  defp test_parser(mod, tokens, expected, inspect \\ false) do
    {:ok, ast} = mod.parse(tokens)

    if inspect, do: IO.inspect(ast, label: ">>> #{to_string(mod)}")

    assert ast == expected
  end
end
