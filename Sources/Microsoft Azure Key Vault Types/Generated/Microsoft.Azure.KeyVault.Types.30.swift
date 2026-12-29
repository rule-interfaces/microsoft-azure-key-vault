public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifetimeAction: Hashable, Sendable, JSON.Coded {
        public var trigger: Microsoft.Azure.KeyVault.Trigger?
        public var action: Microsoft.Azure.KeyVault.Action?

        public init(trigger: Microsoft.Azure.KeyVault.Trigger? = nil, action: Microsoft.Azure.KeyVault.Action? = nil) {
            self.trigger = trigger
            self.action = action
        }
    }
}
