defmodule TgMiniappTest.Accounts.User do
  use Ash.Resource,
    otp_app: :tg_miniapp_test,
    domain: TgMiniappTest.Accounts,
    data_layer: AshPostgres.DataLayer,
    authorizers: [Ash.Policy.Authorizer],
    extensions: [AshAuthentication]

  authentication do
    add_ons do
      log_out_everywhere do
        apply_on_password_change? true
      end
    end

    tokens do
      enabled? true
      token_resource TgMiniappTest.Accounts.Token
      signing_secret TgMiniappTest.Secrets
      store_all_tokens? true
      require_token_presence_for_authentication? true
    end
  end

  postgres do
    table "users"
    repo TgMiniappTest.Repo
  end

  actions do
    defaults [:read]

    create :sign_in_with_telegram do
      argument :init_data, :string, allow_nil?: false
      upsert? true
      upsert_identity :telegram_id
      change TgMiniappTest.Accounts.Changes.VerifyTelegram
    end

    read :get_by_subject do
      description "Get a user by the subject claim in a JWT"
      argument :subject, :string, allow_nil?: false
      get? true
      prepare AshAuthentication.Preparations.FilterBySubject
    end
  end

  policies do
    bypass AshAuthentication.Checks.AshAuthenticationInteraction do
      authorize_if always()
    end

    policy action(:sign_in_with_telegram) do
      authorize_if always()
    end
  end

  attributes do
    uuid_primary_key :id

    attribute :telegram_id, :string do
      allow_nil? false
      public? true
    end

    attribute :first_name, :string, public?: true
    attribute :last_name, :string, public?: true
    attribute :username, :string, public?: true
    attribute :picture, :string, public?: true
  end

  identities do
    identity :telegram_id, [:telegram_id]
  end
end
