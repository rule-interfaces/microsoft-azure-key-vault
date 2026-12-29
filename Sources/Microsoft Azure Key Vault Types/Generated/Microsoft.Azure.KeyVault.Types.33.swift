import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateListResult: Hashable, Sendable, JSON.Coded {
        public var value: [Microsoft.Azure.KeyVault.CertificateItem]?
        @Named("nextLink")
        public var nextLink: String?

        public init(value: [Microsoft.Azure.KeyVault.CertificateItem]? = nil, nextLink: String? = nil) {
            self.value = value
            self.nextLink = nextLink
        }
    }
}
