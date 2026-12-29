#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Microsoft_Azure_Key_Vault_Types
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Microsoft.Azure.KeyVault.Indirect.init(_:)", expected: 1) { Benchmark.consume(Microsoft.Azure.KeyVault.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Microsoft.Azure.KeyVault.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Microsoft.Azure.KeyVault.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
        }
    }
#endif
