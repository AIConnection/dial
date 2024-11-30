defmodule Dial.ParserTest do
  use ExUnit.Case

  test "dial lexer to COMMAND AGENT" do
    code = ~c"""
    COMMAND AGENT "agent_test-1"
      TASK "Task_test-01"
      DETAILS {
        "Prop1": "Val1",
        "Prop2": 999,
        "Prop3": 88.999
      }
    """

    {:ok, tokens, _} = :dial_lexer.string(code)

    expected =
      {
        :cmd,
        :agent,
        {
          :string,
          1,
          ~c"agent_test-1"
        },
        {
          :task,
          {
            :string,
            2,
            ~c"Task_test-01"
          }
        },
        {
          :json, %{"Prop1" => "Val1", "Prop2" => 999, "Prop3" => 88.999}}
      }

    test_parser(:dial_parser, tokens, expected)
  end

  test "dial parser QUERY HUB" do
    code = ~c"""
    QUERY HUBS
      WHERE status EQUAL "open"
        AND agent CONTAIN ["agent_test-01", "agent_test-02"]
        OR topic NOT_EQUAL "topic_test-01"
        AND prop_test >= 99
        AND prop_test_2 < 88.99
      RETURN [
        "prop01",
        "prop02",
        "prop03"
      ]
    """

    {:ok, tokens, _} = :dial_lexer.string(code)

    expected =
      {
        :sel,
        :hub,
        {
          :clause,
          {
            {:prop, 2, ~c"status"},
            {:comp, 2, ~c"=="},
            {:string, 2, ~c"open"},
            {
              {:logic, 3, :and},
              {
                {:prop, 3, ~c"agent"},
                {:comp, 3, ~c"=:="},
                {:strings, 3, [~c"agent_test-01", ~c"agent_test-02"]},
                {
                  {:logic, 4, :or},
                  {
                    {:prop, 4, ~c"topic"},
                    {:comp, 4, ~c"!="},
                    {:string, 4, ~c"topic_test-01"},
                    {
                      {:logic, 5, :and},
                      {
                        {:prop, 5, ~c"prop_test"},
                        {:comp, 5, ~c">="},
                        {:int, 5, 99},
                        {
                          {:logic, 6, :and},
                          {
                            {:prop, 6, ~c"prop_test_2"},
                            {:comp, 6, ~c"<"},
                            {:dec, 6, 88.99}
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          },
          {:ret, {:strings, 7, [~c"prop01", ~c"prop02", ~c"prop03"]}}
        }
      }

    test_parser(:dial_parser, tokens, expected)
  end

  test "dial parser simple QUERY HUB" do
    code = ~c"""
    QUERY HUBS
      WHERE status NOT_CONTAIN ["offline", "open"]
      RETURN ["Prop01"]
    """

    {:ok, tokens, _} = :dial_lexer.string(code)

    expected =
      {
        :sel,
        :hub,
        {
          :clause,
          {
            {:prop, 2, ~c"status"},
            {:comp, 2, ~c"!=:="},
            {:strings, 2, [~c"offline", ~c"open"]}
          },
          {
            :ret,
            {:strings, 3, [~c"Prop01"]}
          }
        }
      }

    test_parser(:dial_parser, tokens, expected)
  end

  test "dial parser QUERY AGENT" do
    code = ~c"""
    QUERY AGENTS
      FROM HUBS ["Hub01", "Hub02"]
      WHERE status NOT_CONTAIN ["offline", "open"]
      RETURN ["Prop01"]
    """

    {:ok, tokens, _} = :dial_lexer.string(code)

    expected =
      {
        :sel,
        :agent,
        {
          :from,
          :hub,
          {:strings, 2, [~c"Hub01", ~c"Hub02"]}
        },
        {
          :clause,
          {
            {:prop, 3, ~c"status"},
            {:comp, 3, ~c"!=:="},
            {:strings, 3, [~c"offline", ~c"open"]}
          },
          {
            :ret,
            {:strings, 4, [~c"Prop01"]}
          }
        }
      }

    test_parser(:dial_parser, tokens, expected)
  end

  test "dial parser QUERY ONTOLOGY" do
    code = ~c"""
    QUERY ONTOLOGIES
      FROM HUB "Hub01"
      WHERE status EQUAL "online"
        AND capabilities CONTAIN ["Cap01", "Cap02"]
        OR agents NOT_EQUAL "agent_test-01"
      RETURN ["Prop01", "Prop02"]
    """

    {:ok, tokens, _} = :dial_lexer.string(code)

    expected =
      {
        :sel,
        :owl,
        {
          :from,
          :hub,
          {:string, 2, ~c"Hub01"}
        },
        {
          :clause,
          {
            {:prop, 3, ~c"status"},
            {:comp, 3, ~c"=="},
            {:string, 3, ~c"online"},
            {
              {:logic, 4, :and},
              {
                {:prop, 4, ~c"capabilities"},
                {:comp, 4, ~c"=:="},
                {:strings, 4, [~c"Cap01", ~c"Cap02"]},
                {
                  {:logic, 5, :or},
                  {
                    {:prop, 5, ~c"agents"},
                    {:comp, 5, ~c"!="},
                    {:string, 5, ~c"agent_test-01"}
                  }
                }
              }
            }
          },
          {
            :ret,
            {:strings, 6, [~c"Prop01", ~c"Prop02"]}
          }
        }
      }

    test_parser(:dial_parser, tokens, expected)
  end

  test "dial parser DEFINE AGENT" do
    code = ~c"""
    DEFINE AGENT "agent_test-01"
      IN HUB "Hub_test-01"
      CAPABILITIES ["Cap01", "Cap02","Cap03"]
      TOPIC "agent/test-01"
    """

    {:ok, tokens, _} = :dial_lexer.string(code)

    expected_ast =
      {
        :def,
        :agent,
        {:string, 1, ~c"agent_test-01"},
        {
          :in,
          :hub,
          {:string, 2, ~c"Hub_test-01"}
        },
        {
          :cap,
          {:strings, 3, [~c"Cap01", ~c"Cap02", ~c"Cap03"]}
        },
        {
          :top,
          {:string, 4, ~c"agent/test-01"}
        }
      }

    test_parser(:dial_parser, tokens, expected_ast)
  end

  test "dial parser DEFINE HUB" do
    code = ~c"""
    DEFINE HUB "hub_test-01"
      IN HOST "dial://hostname:port"
    """

    {:ok, tokens, _} = :dial_lexer.string(code)

    expected_ast =
      {
        :def,
        :hub,
        {:string, 1, ~c"hub_test-01"},
        {
          :in,
          :host,
          {:string, 2, ~c"dial://hostname:port"}
        }
      }

    test_parser(:dial_parser, tokens, expected_ast)
  end

  defp test_parser(mod, tokens, expected, inspect \\ false) do
    if inspect, do: IO.inspect(tokens, label: ">>> #{to_string(mod)} TOKEN")

    {:ok, ast} = mod.parse(tokens)

    if inspect, do: IO.inspect(ast, label: ">>> #{to_string(mod)} AST")

    assert ast == expected
  end
end
