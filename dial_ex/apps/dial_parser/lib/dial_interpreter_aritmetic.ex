defmodule Dial.Interpreter.Aritmetic do
  # two mutally recursive data types, defining the AST
  @type expr_ast ::
          {:mult, aterm, aterm}
          | {:divi, aterm, aterm}
          | {:plus, aterm, aterm}
          | {:minus, aterm, aterm}
          | aterm

  @type aterm ::
          {:number, any(), integer()}
          | {:oid, any()}
          | expr_ast

  # and the spec for evaluator function
  @spec eval(expr_ast, store :: map) :: integer()
  # where `store` is a map of oids to their values

  # evaluating a number returns its value
  def eval({:number, _, n}, _store), do: n
  # evaluating an oid returns its value from the store
  # or throws an exception
  def eval({:oid, _, oid}, store) do
    case Map.fetch(store, oid) do
      {:ok, val} -> val
      :error -> throw({:undefined, oid})
    end
  end

  # evaluation a binary operation is an application
  # of a corresponding operator to the lhs and rhs
  # evaluated recursively
  def eval({:mult, lhs, rhs}, s), do: eval(lhs, s) * eval(rhs, s)
  def eval({:divi, lhs, rhs}, s), do: div(eval(lhs, s), eval(rhs, s))
  def eval({:plus, lhs, rhs}, s), do: eval(lhs, s) + eval(rhs, s)
  def eval({:minus, lhs, rhs}, s), do: eval(lhs, s) - eval(rhs, s)
end
