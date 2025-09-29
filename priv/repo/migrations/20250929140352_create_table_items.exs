# priv/repo/migrations/TIMESTAMP_create_table_items.exs
defmodule MyApp.Repo.Migrations.CreateTableItems do
  use Ecto.Migration

  def change do
    create table(:table_items) do
      add :name, :string, null: false
      add :description, :text

      add :rating1, :float
      add :rating2, :float
      add :average_rating, :float

      add :custom_field_values, :map, default: %{} 

      add :table_id, references(:tables, on_delete: :delete_all), null: false

      timestamps()
    end

    create index(:table_items, [:table_id])
  end
end
