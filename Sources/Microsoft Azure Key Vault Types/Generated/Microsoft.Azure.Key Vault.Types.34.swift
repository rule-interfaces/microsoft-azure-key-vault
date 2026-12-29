public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var contacts: [Microsoft.Azure.`Key Vault`.Contact]?

        public init(id: String? = nil, contacts: [Microsoft.Azure.`Key Vault`.Contact]? = nil) {
            self.id = id
            self.contacts = contacts
        }
    }
}
