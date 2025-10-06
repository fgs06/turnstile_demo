defmodule TurnstileDemoWeb.Turnstile do
  @verify_url "https://challenges.cloudflare.com/turnstile/v0/siteverify"

  def verify(token, remote_ip \\ nil) do
    secret = System.fetch_env!("TURNSTILE_SECRET_KEY")

    body =
      URI.encode_query(%{
        "secret" => secret,
        "response" => token,
        "remoteip" => remote_ip
      })

    headers = [{"content-type", "application/x-www-form-urlencoded"}]

    case :httpc.request(
           :post,
           {@verify_url, headers, "application/x-www-form-urlencoded", body},
           [],
           []
         ) do
      {:ok, {{_, 200, _}, _headers, resp_body}} ->
        resp_body
        |> to_string()
        |> Jason.decode!()

      {:error, reason} ->
        {:error, reason}
    end
  end
end
