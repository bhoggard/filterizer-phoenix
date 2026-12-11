defmodule Filterizer.Repo.Migrations.CreateNeighborhoods do
  use Ecto.Migration

  def change do
    create table(:neighborhoods) do
      add :name, :string

      timestamps(type: :utc_datetime)
    end
  end
end
