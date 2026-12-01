Mox.defmock(Inter.ClientMock, for: Inter.TokenFetcher)

# The integration tests call the Inter sandbox with a real certificate and key.
# Without them (INTER_API_CERT unset or empty, as in a fork or a repo with no
# secrets) they are skipped instead of failing.
exclude = if System.get_env("INTER_API_CERT", "") == "", do: [:integration], else: []
ExUnit.start(exclude: exclude)
