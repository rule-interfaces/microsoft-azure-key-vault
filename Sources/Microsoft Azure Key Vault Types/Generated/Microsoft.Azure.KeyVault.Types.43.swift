import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedCertificateListResult: Hashable, Sendable, JSON.Coded {
        public var value: [Microsoft.Azure.KeyVault.DeletedCertificateItem]?
        @Named("nextLink")
        public var nextLink: String?

        public init(value: [Microsoft.Azure.KeyVault.DeletedCertificateItem]? = nil, nextLink: String? = nil) {
            self.value = value
            self.nextLink = nextLink
        }
    }
}
