# priv/repo/migrations/TIMESTAMP_create_tables.exs
defmodule MyApp.Repo.Migrations.CreateTables do
  use Ecto.Migration

  def change do
    create table(:tables) do
      add :name, :string, null: false
      add :category, :string
      add :custom_fields, :map, default: %{} 

      add :user1_id, references(:users, on_delete: :delete_all), null: false
      add :user2_id, references(:users, on_delete: :nilify_all)

      timestamps()
    end

    create index(:tables, [:user1_id])
    create index(:tables, [:user2_id])
  end
end
