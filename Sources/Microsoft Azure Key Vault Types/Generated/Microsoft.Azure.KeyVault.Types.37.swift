public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerBundle: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var provider: String?
        public var credentials: Microsoft.Azure.KeyVault.IssuerCredentials?
        public var orgDetails: Microsoft.Azure.KeyVault.OrganizationDetails?
        public var attributes: Microsoft.Azure.KeyVault.IssuerAttributes?

        public init(
            id: String? = nil,
            provider: String? = nil,
            credentials: Microsoft.Azure.KeyVault.IssuerCredentials? = nil,
            orgDetails: Microsoft.Azure.KeyVault.OrganizationDetails? = nil,
            attributes: Microsoft.Azure.KeyVault.IssuerAttributes? = nil
        ) {
            self.id = id
            self.provider = provider
            self.credentials = credentials
            self.orgDetails = orgDetails
            self.attributes = attributes
        }
    }
}
