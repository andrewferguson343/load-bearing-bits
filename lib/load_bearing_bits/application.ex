defmodule LoadBearingBits.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LoadBearingBitsWeb.Telemetry,
      LoadBearingBits.Repo,
      {DNSCluster, query: Application.get_env(:load_bearing_bits, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: LoadBearingBits.PubSub},
      LoadBearingBitsWeb.RateLimiter,
      # Start a worker by calling: LoadBearingBits.Worker.start_link(arg)
      # {LoadBearingBits.Worker, arg},
      # Start to serve requests, typically the last entry
      LoadBearingBitsWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: LoadBearingBits.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LoadBearingBitsWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
