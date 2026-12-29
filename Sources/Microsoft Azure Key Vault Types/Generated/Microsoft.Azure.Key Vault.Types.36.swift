import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateIssuerListResult: Hashable, Sendable, JSON.Coded {
        public var value: [Microsoft.Azure.`Key Vault`.CertificateIssuerItem]?
        @Named("nextLink")
        public var nextLink: String?

        public init(value: [Microsoft.Azure.`Key Vault`.CertificateIssuerItem]? = nil, nextLink: String? = nil) {
            self.value = value
            self.nextLink = nextLink
        }
    }
}
