defmodule LoadBearingBits.Repo do
  use Ecto.Repo,
    otp_app: :load_bearing_bits,
    adapter: Ecto.Adapters.Postgres
end
