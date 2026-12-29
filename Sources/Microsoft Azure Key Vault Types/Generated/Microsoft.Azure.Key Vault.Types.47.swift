import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifetimeActionsTrigger: Hashable, Sendable, JSON.Coded {
        @Named("timeAfterCreate")
        public var timeAfterCreate: String?
        @Named("timeBeforeExpiry")
        public var timeBeforeExpiry: String?

        public init(timeAfterCreate: String? = nil, timeBeforeExpiry: String? = nil) {
            self.timeAfterCreate = timeAfterCreate
            self.timeBeforeExpiry = timeBeforeExpiry
        }
    }
}
