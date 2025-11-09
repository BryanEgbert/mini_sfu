defmodule MiniSfu.Repo do
  use Ecto.Repo,
    otp_app: :mini_sfu,
    adapter: Ecto.Adapters.Postgres
end
