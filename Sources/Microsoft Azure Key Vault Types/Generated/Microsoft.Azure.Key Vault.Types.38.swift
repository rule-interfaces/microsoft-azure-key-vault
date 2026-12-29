public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerCredentials: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var pwd: String?

        public init(accountId: String? = nil, pwd: String? = nil) {
            self.accountId = accountId
            self.pwd = pwd
        }
    }
}

extension Microsoft.Azure.`Key Vault`.IssuerCredentials: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accountId": accountId as Any,
                "pwd": pwd.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
