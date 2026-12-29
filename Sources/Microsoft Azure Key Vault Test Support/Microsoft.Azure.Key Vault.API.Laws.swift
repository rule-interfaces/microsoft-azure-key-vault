public import Microsoft_Azure_Key_Vault

extension Microsoft.Azure.`Key Vault`.API {
    public enum Laws {}
}

extension Microsoft.Azure.`Key Vault`.API.Laws {
    public static func reads(_ call: Microsoft.Azure.`Key Vault`.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Microsoft.Azure.`Key Vault`.API.router)
    }
}
