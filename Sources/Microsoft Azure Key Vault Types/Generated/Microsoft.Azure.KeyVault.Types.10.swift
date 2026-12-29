import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyRotationPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("lifetimeActions")
        public var lifetimeActions: [Microsoft.Azure.KeyVault.LifetimeActions]?
        public var attributes: Microsoft.Azure.KeyVault.KeyRotationPolicyAttributes?

        public init(id: String? = nil, lifetimeActions: [Microsoft.Azure.KeyVault.LifetimeActions]? = nil, attributes: Microsoft.Azure.KeyVault.KeyRotationPolicyAttributes? = nil) {
            self.id = id
            self.lifetimeActions = lifetimeActions
            self.attributes = attributes
        }
    }
}
