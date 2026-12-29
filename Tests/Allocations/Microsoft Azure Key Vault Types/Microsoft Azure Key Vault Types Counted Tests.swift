#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Microsoft_Azure_Key_Vault_Types
    import Testing

    extension Allocations {
        @Test
        func `Mirror of a secret`() {
            let bundle = Microsoft.Azure.KeyVault.SecretBundle(value: "value")
            // CEILING: a mirror boxes its children, and one child is the word that stands for the hidden value.
            Self.record("Microsoft.Azure.KeyVault.SecretBundle.customMirror", expected: 5) {
                Benchmark.consume(bundle.customMirror)
            }
        }

        @Test
        func `Mirror of a deleted secret`() {
            let bundle = Microsoft.Azure.KeyVault.DeletedSecretBundle(value: "value")
            // CEILING: a mirror boxes its children, and one child is the word that stands for the hidden value.
            Self.record("Microsoft.Azure.KeyVault.DeletedSecretBundle.customMirror", expected: 5) {
                Benchmark.consume(bundle.customMirror)
            }
        }
    }
#endif
