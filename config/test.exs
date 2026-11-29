import Config

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :load_bearing_bits, LoadBearingBits.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "load_bearing_bits_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :load_bearing_bits, LoadBearingBitsWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "a2LhLDM0EcbkADAYHE+AuDYQdZ24NghQy9G7lTqhrryjEQdKBKQb1zre3Uuz9uza",
  server: false

# In test we don't send emails
config :load_bearing_bits, LoadBearingBits.Mailer, adapter: Swoosh.Adapters.Test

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

# Tests exercise the gate with the scaffold's example topic (config.exs keeps it private).
# When you replace the example, list a real topic here or drop this override.
config :load_bearing_bits, public_topics: [:example]

config :load_bearing_bits, :admin_basic_auth, username: "admin", password: "secret"
