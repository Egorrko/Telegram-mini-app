defmodule TgMiniappTestWeb.PageController do
  use TgMiniappTestWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
