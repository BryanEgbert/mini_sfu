defmodule MiniSfu.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      MiniSfuWeb.Telemetry,
      MiniSfu.Repo,
      {DNSCluster, query: Application.get_env(:mini_sfu, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: MiniSfu.PubSub},
      # Start a worker by calling: MiniSfu.Worker.start_link(arg)
      # {MiniSfu.Worker, arg},
      # Start to serve requests, typically the last entry
      MiniSfuWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: MiniSfu.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    MiniSfuWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
