defmodule TgMiniappTest.Accounts.Changes.VerifyTelegram do
  use Ash.Resource.Change
  require Logger

  def change(changeset, _opts, _context) do
    if Ash.Changeset.get_argument(changeset, :init_data) do
      init_data = Ash.Changeset.get_argument(changeset, :init_data)
      bot_token = Application.get_env(:tg_miniapp_test, :telegram_bot_token)

      config = [
        bot_token: bot_token,
        authorization_channel: :web_mini_app
      ]

      # Assent expects a map with "init_data" key for web_mini_app channel
      params = %{"init_data" => init_data}

      case Assent.Strategy.Telegram.callback(config, params) do
        {:ok, %{user: user_params}} ->
          # Assent normalizes keys to OIDC standard (sub, given_name, etc)
          IO.inspect(user_params)

          changeset
          |> Ash.Changeset.force_change_attribute(:telegram_id, to_string(user_params["sub"]))
          |> Ash.Changeset.force_change_attribute(:first_name, user_params["given_name"])
          |> Ash.Changeset.force_change_attribute(:last_name, user_params["family_name"])
          |> Ash.Changeset.force_change_attribute(:username, user_params["preferred_username"])
          |> Ash.Changeset.force_change_attribute(:picture, user_params["picture"])

        {:error, reason} ->
          Logger.warning("Telegram Auth Failed: #{inspect(reason)}")
          Ash.Changeset.add_error(changeset, "Invalid Telegram initData")
      end
    else
      changeset
    end
  end
end
