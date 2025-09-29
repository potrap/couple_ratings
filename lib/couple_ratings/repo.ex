defmodule CoupleRatings.Repo do
  use Ecto.Repo,
    otp_app: :couple_ratings,
    adapter: Ecto.Adapters.Postgres
end
