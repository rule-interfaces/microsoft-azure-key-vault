public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var lifetimePercentage: Int32?
        public var daysBeforeExpiry: Int32?

        public init(lifetimePercentage: Int32? = nil, daysBeforeExpiry: Int32? = nil) {
            self.lifetimePercentage = lifetimePercentage
            self.daysBeforeExpiry = daysBeforeExpiry
        }
    }
}
