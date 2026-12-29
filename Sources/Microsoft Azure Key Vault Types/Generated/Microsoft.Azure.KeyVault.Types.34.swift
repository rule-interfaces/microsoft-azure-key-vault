public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var contacts: [Microsoft.Azure.KeyVault.Contact]?

        public init(id: String? = nil, contacts: [Microsoft.Azure.KeyVault.Contact]? = nil) {
            self.id = id
            self.contacts = contacts
        }
    }
}
