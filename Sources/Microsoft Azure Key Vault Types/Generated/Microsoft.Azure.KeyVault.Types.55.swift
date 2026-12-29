public import JSON
public import JSON_Macros

extension Microsoft.Azure.KeyVault {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var actionType: Microsoft.Azure.KeyVault.Action.ActionType?

        public init(actionType: Microsoft.Azure.KeyVault.Action.ActionType? = nil) {
            self.actionType = actionType
        }
    }
}

extension Microsoft.Azure.KeyVault.Action.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EmailContacts": .emailContacts
            case "AutoRenew": .autoRenew
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailContacts: "EmailContacts"
        case .autoRenew: "AutoRenew"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.KeyVault.Action {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailContacts
        case autoRenew
        case other(String)
    }
}
