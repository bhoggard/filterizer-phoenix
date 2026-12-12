defmodule Filterizer.Repo.Migrations.CreateVenues do
  use Ecto.Migration

  def change do
    create table(:venues) do
      add :name, :string, null: false
      add :address, :string, null: false
      add :website, :string, null: false
      add :neighborhood_id, references(:neighborhoods, on_delete: :nothing), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:venues, [:neighborhood_id])
    create unique_index(:venues, [:name])
  end
end
