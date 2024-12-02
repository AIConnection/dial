defmodule Dial.Compile do
  @moduledoc """
  Compile DIAL.
  """

  @doc """
  Return AST from code in charlist.

  ## Examples

      iex> Dial.Compile.c(~c"DEFINE AGENT \"agent_test\"")
      {:def, :agent, {:string, 1, ~c"agent_test"}}

  """
  def ast(code) when is_list(code) do
    with {:ok, tokens, _} <- :dial_lexer.string(code),
         {:ok, ast} <- :dial_parser.parse(tokens) do
      {:ok, ast}
    else
      {:error, cause} -> {:error, cause}
    end
  end
end
