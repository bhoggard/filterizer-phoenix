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
        name: "Neighborhood #{System.unique_integer([:positive])}"
      })
      |> Filterizer.Listings.create_neighborhood()

    neighborhood
  end

  @doc """
  Generate a venue.
  """
  def venue_fixture(attrs \\ %{}) do
    {:ok, venue} =
      attrs
      |> Enum.into(%{
        address: "some address",
        name: "Gallery #{System.unique_integer([:positive])}",
        website: "https://art-gallery.com",
        neighborhood_id: neighborhood_fixture().id
      })
      |> Filterizer.Listings.create_venue()

    venue
  end
end
