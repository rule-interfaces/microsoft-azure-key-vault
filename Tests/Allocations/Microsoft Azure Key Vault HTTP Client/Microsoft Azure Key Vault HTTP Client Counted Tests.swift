#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Microsoft_Azure_Key_Vault
    import Microsoft_Azure_Key_Vault_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with a token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let vault = IETF.RFC.`3986`.URI(unchecked: "https://shop.vault.azure.net")
            do throws(Microsoft.Azure.KeyVault.Token.Error) {
                let token = try Microsoft.Azure.KeyVault.Token("token")
                // CEILING: the bearer text and the two prepared clients are built in boxes.
                Self.record("Microsoft.Azure.KeyVault.client(token:vault:over:)", expected: 11) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try Microsoft.Azure.KeyVault.client(token: token, vault: vault, over: network))
                    } catch {}
                }
            } catch {}
        }
    }
#endif
