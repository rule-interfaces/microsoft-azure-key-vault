import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyRotationPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("lifetimeActions")
        public var lifetimeActions: [Microsoft.Azure.`Key Vault`.LifetimeActions]?
        public var attributes: Microsoft.Azure.`Key Vault`.KeyRotationPolicyAttributes?

        public init(id: String? = nil, lifetimeActions: [Microsoft.Azure.`Key Vault`.LifetimeActions]? = nil, attributes: Microsoft.Azure.`Key Vault`.KeyRotationPolicyAttributes? = nil) {
            self.id = id
            self.lifetimeActions = lifetimeActions
            self.attributes = attributes
        }
    }
}
