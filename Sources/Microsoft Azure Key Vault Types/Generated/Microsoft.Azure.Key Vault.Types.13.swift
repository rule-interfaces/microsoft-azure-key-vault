import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyListResult: Hashable, Sendable, JSON.Coded {
        public var value: [Microsoft.Azure.`Key Vault`.KeyItem]?
        @Named("nextLink")
        public var nextLink: String?

        public init(value: [Microsoft.Azure.`Key Vault`.KeyItem]? = nil, nextLink: String? = nil) {
            self.value = value
            self.nextLink = nextLink
        }
    }
}
