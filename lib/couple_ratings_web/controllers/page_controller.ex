defmodule CoupleRatingsWeb.PageController do
  use CoupleRatingsWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
