public import Microsoft_Azure_Key_Vault

extension Microsoft.Azure.KeyVault.API {
    public enum Laws {}
}

extension Microsoft.Azure.KeyVault.API.Laws {
    public static func reads(_ call: Microsoft.Azure.KeyVault.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Microsoft.Azure.KeyVault.API.router)
    }
}
