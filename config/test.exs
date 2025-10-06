import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :turnstile_demo, TurnstileDemoWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "l+Whil2MGKZTcEOv8XOkbtsxLN7e12gczmnpzcApB2+Q3+pGL/2TFC3F09HIU99o",
  server: false

# In test we don't send emails
config :turnstile_demo, TurnstileDemo.Mailer, adapter: Swoosh.Adapters.Test

# Disable swoosh api client as it is only required for production adapters
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Enable helpful, but potentially expensive runtime checks
config :phoenix_live_view,
  enable_expensive_runtime_checks: true
