public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerBundle: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var provider: String?
        public var credentials: Microsoft.Azure.`Key Vault`.IssuerCredentials?
        public var orgDetails: Microsoft.Azure.`Key Vault`.OrganizationDetails?
        public var attributes: Microsoft.Azure.`Key Vault`.IssuerAttributes?

        public init(
            id: String? = nil,
            provider: String? = nil,
            credentials: Microsoft.Azure.`Key Vault`.IssuerCredentials? = nil,
            orgDetails: Microsoft.Azure.`Key Vault`.OrganizationDetails? = nil,
            attributes: Microsoft.Azure.`Key Vault`.IssuerAttributes? = nil
        ) {
            self.id = id
            self.provider = provider
            self.credentials = credentials
            self.orgDetails = orgDetails
            self.attributes = attributes
        }
    }
}
