public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifetimeActions: Hashable, Sendable, JSON.Coded {
        public var trigger: Microsoft.Azure.`Key Vault`.LifetimeActionsTrigger?
        public var action: Microsoft.Azure.`Key Vault`.LifetimeActionsType?

        public init(trigger: Microsoft.Azure.`Key Vault`.LifetimeActionsTrigger? = nil, action: Microsoft.Azure.`Key Vault`.LifetimeActionsType? = nil) {
            self.trigger = trigger
            self.action = action
        }
    }
}
