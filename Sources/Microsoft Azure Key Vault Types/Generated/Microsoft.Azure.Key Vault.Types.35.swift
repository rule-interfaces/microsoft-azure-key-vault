public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}
