import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.`Key Vault` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformManaged: Hashable, Sendable, JSON.Coded {
        @Named("certificateUsage")
        public var certificateUsage: String
        public var metadata: JSON?

        public init(certificateUsage: String, metadata: JSON? = nil) {
            self.certificateUsage = certificateUsage
            self.metadata = metadata
        }
    }
}
