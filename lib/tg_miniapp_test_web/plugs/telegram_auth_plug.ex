defmodule TgMiniappTestWeb.Plugs.TelegramAuthPlug do
  @behaviour Plug
  import Plug.Conn
  import Phoenix.Controller
  use TgMiniappTestWeb, :verified_routes

  require Logger

  def init(opts), do: opts

  def call(conn, _opts) do
    conn = fetch_query_params(conn)
    params = conn.query_params
    has_telegram_params = params["tgWebAppData"] || params["initData"]

    if conn.assigns[:current_user] do
      if has_telegram_params do
        conn
        |> redirect(to: ~p"/profile")
        |> halt()
      else
        conn
      end
    else
      check_telegram_auth(conn)
    end
  end

  defp check_telegram_auth(conn) do
    # Check for parameters in query string (passed via JS redirect from hash)
    params = conn.query_params
    init_data = params["tgWebAppData"] || params["initData"]

    if init_data do
      # Use Ash.create to call the action on the User resource
      case Ash.create(TgMiniappTest.Accounts.User, %{init_data: init_data},
             action: :sign_in_with_telegram
           ) do
        {:ok, user} ->
          case AshAuthentication.Jwt.token_for_user(user) do
            {:ok, token, _claims} ->
              user = Ash.Resource.put_metadata(user, :token, token)

              conn
              |> AshAuthentication.Plug.Helpers.store_in_session(user)
              |> put_flash(:info, "Welcome, #{user.first_name}!")
              |> redirect(to: ~p"/profile")
              |> halt()

            {:error, reason} ->
              Logger.warning("Telegram Auth Token Generation Failed: #{inspect(reason)}")

              conn
              |> put_flash(:error, "Authentication failed.")
              |> redirect(to: ~p"/")
              |> halt()
          end

        {:error, errors} ->
          Logger.warning("Telegram Auth Failed: #{inspect(errors)}")

          conn
          |> put_flash(:error, "Telegram authentication failed.")
          # Redirect to home without auth? Or show error page?
          |> redirect(to: ~p"/")
          # If we redirect to home without params, it stops looping.
          |> halt()
      end
    else
      conn
    end
  end
end
