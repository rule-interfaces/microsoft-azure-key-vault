public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateIssuerItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var provider: String?

        public init(id: String? = nil, provider: String? = nil) {
            self.id = id
            self.provider = provider
        }
    }
}
