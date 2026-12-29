#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Microsoft_Azure_Key_Vault
    import Testing

    extension Allocations {
        @Test
        func `Mirror of a request that sets a secret`() {
            let request = MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Set(value: "value")
            // CEILING: a mirror boxes its children, and one child is the word that stands for the hidden value.
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.Request.Set.customMirror", expected: 5) {
                Benchmark.consume(request.customMirror)
            }
        }

        @Test
        func `Mirror of a request that imports a certificate`() {
            let request = MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Import(value: "value", pwd: "word")
            // CEILING: a mirror boxes its children, and two children are the word that stands for a hidden value.
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Request.Import.customMirror", expected: 6) {
                Benchmark.consume(request.customMirror)
            }
        }
    }
#endif
