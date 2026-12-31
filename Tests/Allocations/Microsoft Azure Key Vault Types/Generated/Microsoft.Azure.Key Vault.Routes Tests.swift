#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Microsoft_Azure_Key_Vault_Types
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Microsoft.Azure.`Key Vault`.Indirect.init(_:)", expected: 1) { Benchmark.consume(Microsoft.Azure.`Key Vault`.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Microsoft.Azure.`Key Vault`.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Microsoft.Azure.`Key Vault`.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Microsoft.Azure.`Key Vault`.Indirect<Swift.Int64>.coder
                let value = Microsoft.Azure.`Key Vault`.Indirect<Swift.Int64>(1)
                var buffer = Microsoft.Azure.`Key Vault`.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Microsoft.Azure.`Key Vault`.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
