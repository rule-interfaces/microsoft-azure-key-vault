#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Microsoft_Azure_Key_Vault
    import Microsoft_Azure_Key_Vault_HTTP_Client
    import Synchronization
    import Testing

    @Suite
    struct `Microsoft.Azure.Key Vault Tests` {}

    extension `Microsoft.Azure.Key Vault Tests` {
        static func sent(
            reply: String = #"{"value":"s3cr3t-value","id":"https://shop.vault.azure.net/secrets/db/1"}"#,
            _ call: (MicrosoftAzureKeyVaultContracts.API) async throws(Microsoft.Azure.KeyVault.Failure) -> Void
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, content: reply.utf8.map { Byte($0) })
            }
            let client = try Microsoft.Azure.KeyVault.client(
                token: try Microsoft.Azure.KeyVault.Token("t-test"),
                vault: IETF.RFC.`3986`.URI(unchecked: "https://shop.vault.azure.net"),
                over: network
            )
            try await call(MicrosoftAzureKeyVaultContracts.API(over: client))
            return try #require(asked.withLock { $0.first })
        }

        static func content(_ request: HTTP.Router.Request) -> String {
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `the client sets a secret in the vault with a bearer token and the version of the API`() async throws {
            let request = try await Self.sent { api throws(Microsoft.Azure.KeyVault.Failure) in
                _ = try await api.secrets.set(secretName: "db", .init(value: "s3cr3t-value"))
            }

            #expect(request.method == .put)
            #expect(request.target.reference == "https://shop.vault.azure.net/secrets/db?api-version=2026-04-01")
            #expect(request.headers[.authorization].first?.text == "Bearer t-test")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(Self.content(request) == #"{"value":"s3cr3t-value"}"#)
        }

        @Test
        func `the latest version of a secret is asked without a version`() async throws {
            let request = try await Self.sent { api throws(Microsoft.Azure.KeyVault.Failure) in
                _ = try await api.secrets.get(secretName: "db", .init())
            }

            #expect(request.target.reference == "https://shop.vault.azure.net/secrets/db?api-version=2026-04-01")
        }

        @Test
        func `a next page of the vault is asked at its own address with the token`() async throws {
            let next = "https://shop.vault.azure.net:443/secrets?api-version=2026-04-01&$skiptoken=abc"
            let request = try await Self.sent(reply: #"{"value":[]}"#) { api throws(Microsoft.Azure.KeyVault.Failure) in
                _ = try await api.pages.secrets.list(url: IETF.RFC.`3986`.URI(unchecked: next))
            }

            #expect(request.headers[.authorization].first?.text == "Bearer t-test")
            #expect(request.target.reference == next)
        }

        @Test
        func `a next page on another host is asked without the token`() async throws {
            let next = "https://elsewhere.example/secrets?api-version=2026-04-01"
            let request = try await Self.sent(reply: #"{"value":[]}"#) { api throws(Microsoft.Azure.KeyVault.Failure) in
                _ = try await api.pages.secrets.list(url: IETF.RFC.`3986`.URI(unchecked: next))
            }

            #expect(request.headers[.authorization].isEmpty)
        }
    }
#endif
