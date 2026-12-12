defmodule Filterizer.Listings.Venue do
  use Ecto.Schema
  import Ecto.Changeset

  schema "venues" do
    field :name, :string
    field :address, :string
    field :website, :string

    belongs_to :neighborhood, Filterizer.Listings.Neighborhood

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(venue, attrs) do
    venue
    |> cast(attrs, [:name, :address, :website, :neighborhood_id])
    |> validate_required([:name, :address, :website, :neighborhood_id])
    |> unique_constraint(:name)
    |> validate_url(:website)
    |> assoc_constraint(:neighborhood)
  end

  defp validate_url(changeset, field) do
    validate_change(changeset, field, fn _field, value ->
      uri = URI.parse(value)

      if uri.scheme in ["http", "https"] and uri.host != nil do
        []
      else
        [{field, "is not a valid URL"}]
      end
    end)
  end
end
