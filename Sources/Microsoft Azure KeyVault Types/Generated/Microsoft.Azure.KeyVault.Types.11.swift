public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifetimeActions: Hashable, Sendable, JSON.Coded {
        public var trigger: Microsoft.Azure.KeyVault.LifetimeActionsTrigger?
        public var action: Microsoft.Azure.KeyVault.LifetimeActionsType?

        public init(trigger: Microsoft.Azure.KeyVault.LifetimeActionsTrigger? = nil, action: Microsoft.Azure.KeyVault.LifetimeActionsType? = nil) {
            self.trigger = trigger
            self.action = action
        }
    }
}
