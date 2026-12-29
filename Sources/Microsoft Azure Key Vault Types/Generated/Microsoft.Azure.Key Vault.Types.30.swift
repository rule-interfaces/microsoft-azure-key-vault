public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifetimeAction: Hashable, Sendable, JSON.Coded {
        public var trigger: Microsoft.Azure.`Key Vault`.Trigger?
        public var action: Microsoft.Azure.`Key Vault`.Action?

        public init(trigger: Microsoft.Azure.`Key Vault`.Trigger? = nil, action: Microsoft.Azure.`Key Vault`.Action? = nil) {
            self.trigger = trigger
            self.action = action
        }
    }
}
