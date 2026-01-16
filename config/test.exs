import Config
config :tg_miniapp_test, token_signing_secret: "gYOX4FM4EBIVcL6l0+HeX0z2ZXz2e3xs"
config :bcrypt_elixir, log_rounds: 1
config :ash, policies: [show_policy_breakdowns?: true], disable_async?: true

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :tg_miniapp_test, TgMiniappTest.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "tg_miniapp_test_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :tg_miniapp_test, TgMiniappTestWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "Et+mbvmFFM/Ksmc7N/4Gdk1et4Hdy/D9+ALuYACaD6QTlbfA7E3ulfHGc2X8Jq3/",
  server: false

# In test we don't send emails
config :tg_miniapp_test, TgMiniappTest.Mailer, adapter: Swoosh.Adapters.Test

# Disable swoosh api client as it is only required for production adapters
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Enable helpful, but potentially expensive runtime checks
config :phoenix_live_view,
  enable_expensive_runtime_checks: true

# Sort query params output of verified routes for robust url comparisons
config :phoenix,
  sort_verified_routes_query_params: true
