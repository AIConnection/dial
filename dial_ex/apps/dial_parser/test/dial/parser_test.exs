defmodule Dial.ParserTest do
  use ExUnit.Case

  test "dial parser COMMAND AGENT" do
    code = ~c"""
    COMMAND AGENT "agent_test-01"
      TASK "task_test-01"
      DETAIL {"prop1": "val1", "prop2": 99}
    """

    {:ok, tokens, _} = :lexer_dial.string(code)

    expected =
      {:cmd, {:type, 1, :agent}, {:id, 1, ~c"\"agent_test-01\""}, {:id, 2, ~c"\"task_test-01\""},
       {:details, 3, ~c"{\"prop1\": \"val1\", \"prop2\": 99}"}}

    test_parser(:parser_dial, tokens, expected)
  end

  test "dial parser QUERY HUB" do
    code = ~c"""
    QUERY HUB
      WHERE status EQUAL "open"
        AND agent CONTAIN ["agent_test-01", "agent_test-02"]
        OR topic NOT_EQUAL "topic_test-01"
        AND prop_test >= 99
        AND prop_test_2 >= 99.88
      RETURN ["prop01", "prop02", "prop03"]
    """

    {:ok, tokens, _} = :lexer_dial.string(code)

    expected =
      {
        :sel,
        {:type, 1, :hub},
        {
          :where,
          {:prop, 2, ~c"status"},
          {:comp, 2, :==},
          {:id, 2, ~c"\"open\""},
          {{:cond, 3, :and},
           {:where, {:prop, 3, ~c"agent"}, {:comp, 3, :"lists:member"},
            {:ids, 3, ~c"[\"agent_test-01\", \"agent_test-02\"]"},
            {{:cond, 4, :or},
             {:where, {:prop, 4, ~c"topic"}, {:comp, 4, :"/="}, {:id, 4, ~c"\"topic_test-01\""},
              {{:cond, 5, :and},
               {:where, {:prop, 5, ~c"prop_test"}, {:comp, 5, :>=}, {:int, 5, 99},
                {{:cond, 6, :and},
                 {:where, {:prop, 6, ~c"prop_test_2"}, {:comp, 6, :>=}, {:float, 6, 99.88}}}}}}}}}
        },
        {:ret, {:ids, 7, ~c"[\"prop01\", \"prop02\", \"prop03\"]"}}
      }

    test_parser(:parser_dial, tokens, expected)
  end

  test "dial parser QUERY AGENT" do
    code = ~c"""
    QUERY AGENT
      IN HUB ["Hub01", "Hub02"]
      WHERE status EQUAL "open"
      RETURN ["prop01"]
    """

    {:ok, tokens, _} = :lexer_dial.string(code)

    expected =
      {:sel, {:type, 1, :agent}, {:in, {:type, 2, :hub}, {:ids, 2, ~c"[\"Hub01\", \"Hub02\"]"}},
       {:where, {:prop, 3, ~c"status"}, {:comp, 3, :==}, {:id, 3, ~c"\"open\""}},
       {:ret, {:ids, 4, ~c"[\"prop01\"]"}}}

    test_parser(:parser_dial, tokens, expected)
  end

  test "dial parser QUERY ONTOLOGY" do
    code = ~c"""
    QUERY ONTOLOGY
      IN HUB ["Hub01", "Hub02"]
      WHERE status EQUAL "open"
      RETURN ["prop01"]
    """

    {:ok, tokens, _} = :lexer_dial.string(code)

    expected =
      {:sel, {:type, 1, :ontology},
       {:in, {:type, 2, :hub}, {:ids, 2, ~c"[\"Hub01\", \"Hub02\"]"}},
       {:where, {:prop, 3, ~c"status"}, {:comp, 3, :==}, {:id, 3, ~c"\"open\""}},
       {:ret, {:ids, 4, ~c"[\"prop01\"]"}}}

    test_parser(:parser_dial, tokens, expected)
  end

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

  defp test_parser(mod, tokens, expected, inspect \\ false) do
    if inspect, do: IO.inspect(tokens, label: ">>> #{to_string(mod)} TOKEN")

    {:ok, ast} = mod.parse(tokens)

    if inspect, do: IO.inspect(ast, label: ">>> #{to_string(mod)} AST")

    assert ast == expected
  end
end
