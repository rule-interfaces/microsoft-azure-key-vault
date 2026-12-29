public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyVerifyResult: Hashable, Sendable, JSON.Coded {
        public var value: Bool?

        public init(value: Bool? = nil) {
            self.value = value
        }
    }
}
