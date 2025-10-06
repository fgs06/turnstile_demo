defmodule TurnstileDemoWeb.PageController do
  use TurnstileDemoWeb, :controller
  require Logger

  def home(conn, _params) do
    render(conn, :home)
  end

  def verify_turnstile(conn, %{"cf-turnstile-response" => token}) do
  secret = System.fetch_env!("0x4AAAAAAB3N2JBf1q5CKC4sCxGFCt1Itsc")

  body = Jason.encode!(%{
    "secret" => secret,
    "response" => token
  })

  headers = [{"content-type", "application/json"}]

  case :hackney.request(:post, "https://challenges.cloudflare.com/turnstile/v0/siteverify", headers, body, []) do
    {:ok, 200, _resp_headers, client_ref} ->
      {:ok, resp_body} = :hackney.body(client_ref)
      %{"success" => success} = Jason.decode!(resp_body)

      if success do
        conn
        |> put_flash(:info, "Turnstile verification passed!")
        |> redirect(to: ~p"/")
      else
        conn
        |> put_flash(:error, "Turnstile verification failed!")
        |> redirect(to: ~p"/")
      end

    _ ->
      conn
      |> put_flash(:error, "Error verifying Turnstile")
      |> redirect(to: ~p"/")
  end
end

  # Fallback when no param was submitted
  def verify_turnstile(conn, _params) do
    conn
    |> put_flash(:error, "Turnstile token missing")
    |> redirect(to: ~p"/")
  end
end
