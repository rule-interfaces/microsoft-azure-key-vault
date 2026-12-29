import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretProperties: Hashable, Sendable, JSON.Coded {
        @Named("contentType")
        public var contentType: String?

        public init(contentType: String? = nil) {
            self.contentType = contentType
        }
    }
}
