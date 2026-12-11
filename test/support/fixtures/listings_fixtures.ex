defmodule Filterizer.ListingsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Filterizer.Listings` context.
  """

  @doc """
  Generate a neighborhood.
  """
  def neighborhood_fixture(attrs \\ %{}) do
    {:ok, neighborhood} =
      attrs
      |> Enum.into(%{
        name: "some name"
      })
      |> Filterizer.Listings.create_neighborhood()

    neighborhood
  end
end
