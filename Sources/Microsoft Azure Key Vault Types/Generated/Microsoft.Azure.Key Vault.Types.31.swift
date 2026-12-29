public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerParameters: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var cty: String?
        public var certTransparency: Bool?

        public init(name: String? = nil, cty: String? = nil, certTransparency: Bool? = nil) {
            self.name = name
            self.cty = cty
            self.certTransparency = certTransparency
        }
    }
}
