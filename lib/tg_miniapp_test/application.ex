defmodule TgMiniappTest.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      TgMiniappTestWeb.Telemetry,
      TgMiniappTest.Repo,
      {DNSCluster, query: Application.get_env(:tg_miniapp_test, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: TgMiniappTest.PubSub},
      # Start a worker by calling: TgMiniappTest.Worker.start_link(arg)
      # {TgMiniappTest.Worker, arg},
      # Start to serve requests, typically the last entry
      TgMiniappTestWeb.Endpoint,
      {AshAuthentication.Supervisor, [otp_app: :tg_miniapp_test]}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: TgMiniappTest.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    TgMiniappTestWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
