import JSON
import JSON_Macros

extension Microsoft.Azure.`Key Vault`.Failure.Refusal {
    @Coded(keys: .snake, nulls: .omitted)
    struct Envelope: Hashable, Sendable, JSON.Coded {
        var error: Microsoft.Azure.`Key Vault`.ErrorDetail
    }
}
