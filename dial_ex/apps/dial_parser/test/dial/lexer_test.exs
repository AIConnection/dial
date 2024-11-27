defmodule Dial.LexerTest do
  use ExUnit.Case

  test "dial lexer only DEFINE AGENT" do
    code = ~c"""
    DEFINE AGENT "agent_test-01"
    """

    expected = [{:define, 1}, {:type, 1, :agent}, {:id, 1, ~c"\"agent_test-01\""}]
    test_lexer(:lexer_dial, code, expected)
  end

  test "dial lexer to COMMAND" do
    code = ~c"""
    COMMAND AGENT "agent_test-1"
      IN HUB ["hub-1", "hub-2"]
      TASK "task_test-1"
      DETAIL { "pickup_location": "Pharmacy X", "delivery_location": "Hospital Y", "deadline": "2024-11-24 14:00" }
    """

    expected_tokens = [
      {:command, 1},
      {:type, 1, :agent},
      {:id, 1, ~c"\"agent_test-1\""},
      {:in, 2},
      {:type, 2, :hub},
      {:ids, 2, ~c"[\"hub-1\", \"hub-2\"]"},
      {:type, 3, :task},
      {:id, 3, ~c"\"task_test-1\""},
      {:detail, 4},
      {:details, 4,
       ~c"{ \"pickup_location\": \"Pharmacy X\", \"delivery_location\": \"Hospital Y\", \"deadline\": \"2024-11-24 14:00\" }"}
    ]

    test_lexer(:lexer_dial, code, expected_tokens)
  end

  test "dial lexer to QUERY" do
    code = ~c"""
    QUERY AGENT "agent_test-1"
      RETURN ["AgentId", "Capabalities", "etc"]
    """

    expected_tokens = [
      {:query, 1},
      {:type, 1, :agent},
      {:id, 1, ~c"\"agent_test-1\""},
      {:return, 2},
      {:ids, 2, ~c"[\"AgentId\", \"Capabalities\", \"etc\"]"}
    ]

    test_lexer(:lexer_dial, code, expected_tokens)
  end

  test "dial lexer to DEFINE AGENT" do
    code = ~c"""
    DEFINE AGENT "agent_test-1"
           IN HUB "HubA"
      # COMMENT here...
           ONTOLOGY ["OntologyA"]
           CAPABILITY ["Capability1", "Capability2"]
      # COMMENT here...
           TOPIC "agent/AgentA"
    """

    expected_tokens = [
      {:define, 1},
      {:type, 1, :agent},
      {:id, 1, ~c"\"agent_test-1\""},
      {:in, 2},
      {:type, 2, :hub},
      {:id, 2, ~c"\"HubA\""},
      {:ontology, 4},
      {:ids, 4, ~c"[\"OntologyA\"]"},
      {:capability, 5},
      {:ids, 5, ~c"[\"Capability1\", \"Capability2\"]"},
      {:topic, 7},
      {:id, 7, ~c"\"agent/AgentA\""}
    ]

    test_lexer(:lexer_dial, code, expected_tokens)
  end

  defp test_lexer(mod, code, expected, inspect \\ false) do
    {:ok, tokens, _} = mod.string(code)

    if inspect, do: IO.inspect(tokens, label: ">>> #{to_string(mod)}")

    assert tokens == expected
  end
end
