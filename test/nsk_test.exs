defmodule NSKTest do
  use ExUnit.Case
  doctest NSK

  test "greets the world" do
    assert NSK.hello() == :world
  end
end
