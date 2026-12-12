defmodule Filterizer.Listings do
  @moduledoc """
  The Listings context.
  """

  import Ecto.Query, warn: false
  alias Filterizer.Repo

  alias Filterizer.Listings.Neighborhood

  @doc """
  Returns the list of neighborhoods.

  ## Examples

      iex> list_neighborhoods()
      [%Neighborhood{}, ...]

  """
  def list_neighborhoods do
    Repo.all(Neighborhood)
  end

  @doc """
  Gets a single neighborhood.

  Raises `Ecto.NoResultsError` if the Neighborhood does not exist.

  ## Examples

      iex> get_neighborhood!(123)
      %Neighborhood{}

      iex> get_neighborhood!(456)
      ** (Ecto.NoResultsError)

  """
  def get_neighborhood!(id), do: Repo.get!(Neighborhood, id)

  @doc """
  Creates a neighborhood.

  ## Examples

      iex> create_neighborhood(%{field: value})
      {:ok, %Neighborhood{}}

      iex> create_neighborhood(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_neighborhood(attrs) do
    %Neighborhood{}
    |> Neighborhood.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a neighborhood.

  ## Examples

      iex> update_neighborhood(neighborhood, %{field: new_value})
      {:ok, %Neighborhood{}}

      iex> update_neighborhood(neighborhood, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_neighborhood(%Neighborhood{} = neighborhood, attrs) do
    neighborhood
    |> Neighborhood.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a neighborhood.

  ## Examples

      iex> delete_neighborhood(neighborhood)
      {:ok, %Neighborhood{}}

      iex> delete_neighborhood(neighborhood)
      {:error, %Ecto.Changeset{}}

  """
  def delete_neighborhood(%Neighborhood{} = neighborhood) do
    Repo.delete(neighborhood)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking neighborhood changes.

  ## Examples

      iex> change_neighborhood(neighborhood)
      %Ecto.Changeset{data: %Neighborhood{}}

  """
  def change_neighborhood(%Neighborhood{} = neighborhood, attrs \\ %{}) do
    Neighborhood.changeset(neighborhood, attrs)
  end

  alias Filterizer.Listings.Venue

  @doc """
  Returns the list of venues.

  ## Examples

      iex> list_venues()
      [%Venue{}, ...]

  """
  def list_venues do
    Repo.all(Venue)
  end

  @doc """
  Gets a single venue.

  Raises `Ecto.NoResultsError` if the Venue does not exist.

  ## Examples

      iex> get_venue!(123)
      %Venue{}

      iex> get_venue!(456)
      ** (Ecto.NoResultsError)

  """
  def get_venue!(id), do: Repo.get!(Venue, id)

  @doc """
  Creates a venue.

  ## Examples

      iex> create_venue(%{field: value})
      {:ok, %Venue{}}

      iex> create_venue(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_venue(attrs) do
    %Venue{}
    |> Venue.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a venue.

  ## Examples

      iex> update_venue(venue, %{field: new_value})
      {:ok, %Venue{}}

      iex> update_venue(venue, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_venue(%Venue{} = venue, attrs) do
    venue
    |> Venue.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a venue.

  ## Examples

      iex> delete_venue(venue)
      {:ok, %Venue{}}

      iex> delete_venue(venue)
      {:error, %Ecto.Changeset{}}

  """
  def delete_venue(%Venue{} = venue) do
    Repo.delete(venue)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking venue changes.

  ## Examples

      iex> change_venue(venue)
      %Ecto.Changeset{data: %Venue{}}

  """
  def change_venue(%Venue{} = venue, attrs \\ %{}) do
    Venue.changeset(venue, attrs)
  end
end
