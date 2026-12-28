public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDetails: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var adminDetails: [Microsoft.Azure.KeyVault.AdministratorDetails]?

        public init(id: String? = nil, adminDetails: [Microsoft.Azure.KeyVault.AdministratorDetails]? = nil) {
            self.id = id
            self.adminDetails = adminDetails
        }
    }
}
