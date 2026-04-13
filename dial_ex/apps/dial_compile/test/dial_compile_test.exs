defmodule DialCompileTest do
  use ExUnit.Case
  doctest Dial.Compile

  test "ast/1 with stm DEFINE" do
    code = ~c"""
    DEFINE AGENT "agent_test-01"
      IN HUB "Hub_test-01"
      CAPABILITIES ["Cap01", "Cap02","Cap03"]
      TOPIC "agent/test-01"
    """

    expected =
      {
        :ok,
        {
          :def,
          :agent,
          {:string, 1, ~c"agent_test-01"},
          {:in, :hub, {:string, 2, ~c"Hub_test-01"}},
          {
            :cap,
            {:strings, 3, [~c"Cap01", ~c"Cap02", ~c"Cap03"]}
          },
          {
            :top,
            {:string, 4, ~c"agent/test-01"}
          }
        }
      }

    assert Dial.Compile.ast(code) == expected
  end
end
