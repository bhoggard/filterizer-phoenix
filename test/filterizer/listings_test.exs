defmodule Filterizer.ListingsTest do
  use Filterizer.DataCase

  alias Filterizer.Listings

  describe "neighborhoods" do
    alias Filterizer.Listings.Neighborhood

    import Filterizer.ListingsFixtures

    @invalid_attrs %{name: nil}

    test "list_neighborhoods/0 returns all neighborhoods" do
      neighborhood = neighborhood_fixture()
      assert Listings.list_neighborhoods() == [neighborhood]
    end

    test "get_neighborhood!/1 returns the neighborhood with given id" do
      neighborhood = neighborhood_fixture()
      assert Listings.get_neighborhood!(neighborhood.id) == neighborhood
    end

    test "create_neighborhood/1 with valid data creates a neighborhood" do
      valid_attrs = %{name: "some name"}

      assert {:ok, %Neighborhood{} = neighborhood} = Listings.create_neighborhood(valid_attrs)
      assert neighborhood.name == "some name"
    end

    test "create_neighborhood/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Listings.create_neighborhood(@invalid_attrs)
    end

    test "update_neighborhood/2 with valid data updates the neighborhood" do
      neighborhood = neighborhood_fixture()
      update_attrs = %{name: "some updated name"}

      assert {:ok, %Neighborhood{} = neighborhood} =
               Listings.update_neighborhood(neighborhood, update_attrs)

      assert neighborhood.name == "some updated name"
    end

    test "update_neighborhood/2 with invalid data returns error changeset" do
      neighborhood = neighborhood_fixture()

      assert {:error, %Ecto.Changeset{}} =
               Listings.update_neighborhood(neighborhood, @invalid_attrs)

      assert neighborhood == Listings.get_neighborhood!(neighborhood.id)
    end

    test "delete_neighborhood/1 deletes the neighborhood" do
      neighborhood = neighborhood_fixture()
      assert {:ok, %Neighborhood{}} = Listings.delete_neighborhood(neighborhood)
      assert_raise Ecto.NoResultsError, fn -> Listings.get_neighborhood!(neighborhood.id) end
    end

    test "change_neighborhood/1 returns a neighborhood changeset" do
      neighborhood = neighborhood_fixture()
      assert %Ecto.Changeset{} = Listings.change_neighborhood(neighborhood)
    end
  end

  describe "venues" do
    alias Filterizer.Listings.Venue

    import Filterizer.ListingsFixtures

    @invalid_attrs %{name: nil, address: nil, website: nil}

    test "list_venues/0 returns all venues" do
      venue = venue_fixture()
      assert Listings.list_venues() == [venue]
    end

    test "get_venue!/1 returns the venue with given id" do
      venue = venue_fixture()
      assert Listings.get_venue!(venue.id) == venue
    end

    test "create_venue/1 with valid data creates a venue" do
      neighborhood = neighborhood_fixture()

      valid_attrs = %{
        name: "some name",
        address: "some address",
        website: "https://art-gallery.com",
        neighborhood_id: neighborhood.id
      }

      assert {:ok, %Venue{} = venue} = Listings.create_venue(valid_attrs)
      assert venue.name == "some name"
      assert venue.address == "some address"
      assert venue.website == "https://art-gallery.com"
    end

    test "create_venue/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Listings.create_venue(@invalid_attrs)
    end

    test "update_venue/2 with valid data updates the venue" do
      venue = venue_fixture()

      update_attrs = %{
        name: "some updated name",
        address: "some updated address",
        website: "https://art-gallery.com"
      }

      assert {:ok, %Venue{} = venue} = Listings.update_venue(venue, update_attrs)
      assert venue.name == "some updated name"
      assert venue.address == "some updated address"
      assert venue.website == "https://art-gallery.com"
    end

    test "update_venue/2 with invalid data returns error changeset" do
      venue = venue_fixture()
      assert {:error, %Ecto.Changeset{}} = Listings.update_venue(venue, @invalid_attrs)
      assert venue == Listings.get_venue!(venue.id)
    end

    test "delete_venue/1 deletes the venue" do
      venue = venue_fixture()
      assert {:ok, %Venue{}} = Listings.delete_venue(venue)
      assert_raise Ecto.NoResultsError, fn -> Listings.get_venue!(venue.id) end
    end

    test "change_venue/1 returns a venue changeset" do
      venue = venue_fixture()
      assert %Ecto.Changeset{} = Listings.change_venue(venue)
    end
  end
end
