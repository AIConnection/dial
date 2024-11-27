defmodule Dial.ParserTest do
  use ExUnit.Case

  test "dial parser DEFINE AGENT" do
    code = ~c"""
    DEFINE AGENT "agent_test-01"
    IN HUB ["Hub1","Hub2"]
    """

    {:ok, tokens, _} = :lexer_dial.string(code)

    expected_ast =
      {:def, {:type, 1, :agent}, {:id, 1, ~c"\"agent_test-01\""},
       {:in, {:type, 2, :hub}, {:ids, 2, ~c"[\"Hub1\",\"Hub2\"]"}}}

    test_parser(:parser_dial, tokens, expected_ast)
  end

  test "dial parser DEFINE HUB" do
    code = ~c"""
    DEFINE HUB "hub_test-01"
      IN AGENT "agent_test-01"
    """

    {:ok, tokens, _} = :lexer_dial.string(code)

    expected_ast =
      {:def, {:type, 1, :hub}, {:id, 1, ~c"\"hub_test-01\""},
       {:in, {:type, 2, :agent}, {:id, 2, ~c"\"agent_test-01\""}}}

    test_parser(:parser_dial, tokens, expected_ast)
  end

  test "dial parser DEFINE TASK" do
    code = ~c"""
    DEFINE TASK "task_test-01"
    IN AGENT "agent_test-01"
    """

    {:ok, tokens, _} = :lexer_dial.string(code)

    expected_ast =
      {:def, {:type, 1, :task}, {:id, 1, ~c"\"task_test-01\""},
       {:in, {:type, 2, :agent}, {:id, 2, ~c"\"agent_test-01\""}}}

    test_parser(:parser_dial, tokens, expected_ast)
  end

  defp test_parser(mod, tokens, expected, inspect \\ false) do
    if inspect, do: IO.inspect(tokens, label: ">>> #{to_string(mod)} TOKEN")

    {:ok, ast} = mod.parse(tokens)

    if inspect, do: IO.inspect(ast, label: ">>> #{to_string(mod)} AST")

    assert ast == expected
  end
end
