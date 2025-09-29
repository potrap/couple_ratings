defmodule CoupleRatings.Table do
  use Ecto.Schema
  import Ecto.Changeset

  schema "tables" do
    field :name, :string
    field :category, :string
    field :custom_fields, :map, default: %{}

    belongs_to :user1, CoupleRatings.Accounts.User
    belongs_to :user2, CoupleRatings.Accounts.User

    has_many :items, CoupleRatings.TableItem

    timestamps()
  end

  def changeset(table, attrs) do
    table
    |> cast(attrs, [:name, :category, :custom_fields, :user1_id, :user2_id])
    |> validate_required([:name, :user1_id])
  end
end
