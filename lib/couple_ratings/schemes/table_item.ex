defmodule CoupleRatings.TableItem do
  use Ecto.Schema
  import Ecto.Changeset

  schema "table_items" do
    field :name, :string
    field :description, :string

    field :rating1, :float
    field :rating2, :float
    field :average_rating, :float

    field :custom_field_values, :map, default: %{}

    belongs_to :table, CoupleRatings.Table

    timestamps()
  end

  def changeset(item, attrs) do
    item
    |> cast(attrs, [:name, :description, :rating1, :rating2, :average_rating, :custom_field_values, :table_id])
    |> validate_required([:name, :table_id])
    |> put_average()
  end

  defp put_average(changeset) do
    r1 = get_field(changeset, :rating1)
    r2 = get_field(changeset, :rating2)

    avg =
      case {r1, r2} do
        {nil, nil} -> nil
        {r1, nil} -> r1
        {nil, r2} -> r2
        {r1, r2} -> (r1 + r2) / 2
      end

    put_change(changeset, :average_rating, avg)
  end
end
