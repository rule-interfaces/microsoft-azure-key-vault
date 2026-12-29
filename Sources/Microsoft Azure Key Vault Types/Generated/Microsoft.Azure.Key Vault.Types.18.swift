public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyReleaseResult: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}

extension Microsoft.Azure.`Key Vault`.KeyReleaseResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "value": value.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}
