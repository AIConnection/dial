defmodule Dial.LexerTest do
  use ExUnit.Case

  test "dial lexer only DEFINE AGENT" do
    code = ~c"""
    DEFINE AGENT "agent_test-01"
    """

    expected = [{:define, 1}, {:agent, 1}, {:string, 1, ~c"agent_test-01"}]
    test_lexer(:dial_lexer, code, expected)
  end

  test "dial lexer to QUERY AGENT" do
    code = ~c"""
    QUERY AGENTS
      WHERE capabilities CONTAIN "sensoriamento"
      RETURN ["AgentId", "Capabalities", "Tasks"]
    """

    expected_tokens = [
      {:query, 1},
      {:agents, 1},
      {:where, 2},
      {:prop, 2, ~c"capabilities"},
      {:comp, 2, ~c"=:="},
      {:string, 2, ~c"sensoriamento"},
      {:return, 3},
      {:strings, 3, [~c"AgentId", ~c"Capabalities", ~c"Tasks"]}
    ]

    test_lexer(:dial_lexer, code, expected_tokens)
  end

  test "dial lexer to COMMAND" do
    code = ~c"""
    COMMAND AGENT "agent_test-1"
      TASK "Task_test-01"
      DETAILS {
        "Prop1": "Val1",
        "Prop2": 999,
        "Prop3": 88.999
      }
    """

    expected_tokens = [
      {:command, 1},
      {:agent, 1},
      {:string, 1, ~c"agent_test-1"},
      {:task, 2},
      {:string, 2, ~c"Task_test-01"},
      {:details, 3},
      {:json, 3,
       ~c"{\r\n    \"Prop1\": \"Val1\",\r\n    \"Prop2\": 999,\r\n    \"Prop3\": 88.999\r\n  }"}
    ]

    test_lexer(:dial_lexer, code, expected_tokens)
  end

  test "dial lexer to DEFINE AGENT" do
    code = ~c"""
    DEFINE AGENT "agent_test-1"
      IN HUB "HubA"
      # COMMENT here...
      ONTOLOGIES ["OntologyA"]
      CAPABILITIES ["Capability1", "Capability2"]
      # COMMENT here...
      TOPIC "agent/AgentA"
    """

    expected_tokens = [
      {:define, 1},
      {:agent, 1},
      {:string, 1, ~c"agent_test-1"},
      {:in, 2},
      {:hub, 2},
      {:string, 2, ~c"HubA"},
      {:ontologies, 4},
      {:strings, 4, [~c"OntologyA"]},
      {:capabilities, 5},
      {:strings, 5, [~c"Capability1", ~c"Capability2"]},
      {:topic, 7},
      {:string, 7, ~c"agent/AgentA"}
    ]

    test_lexer(:dial_lexer, code, expected_tokens)
  end

  test "dial parser DEFINE HUB" do
    code = ~c"""
    DEFINE HUB "hub_test-01"
      IN HOST "dial://hostname:port"
    """

    expected = [
      {:define, 1},
      {:hub, 1},
      {:string, 1, ~c"hub_test-01"},
      {:in, 2},
      {:host, 2},
      {:string, 2, ~c"dial://hostname:port"}
    ]

    test_lexer(:dial_lexer, code, expected)
  end

  defp test_lexer(mod, code, expected, inspect \\ false) do
    {:ok, tokens, _} = mod.string(code)

    if inspect, do: IO.inspect(tokens, label: ">>> #{to_string(mod)}")

    assert tokens == expected
  end
end
