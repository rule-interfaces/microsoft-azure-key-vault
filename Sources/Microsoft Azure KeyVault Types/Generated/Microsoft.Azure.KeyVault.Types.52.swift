public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetail: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var innererror: Microsoft.Azure.KeyVault.Indirect<Microsoft.Azure.KeyVault.ErrorDetail>?

        public init(code: String? = nil, message: String? = nil, innererror: Microsoft.Azure.KeyVault.Indirect<Microsoft.Azure.KeyVault.ErrorDetail>? = nil) {
            self.code = code
            self.message = message
            self.innererror = innererror
        }
    }
}
