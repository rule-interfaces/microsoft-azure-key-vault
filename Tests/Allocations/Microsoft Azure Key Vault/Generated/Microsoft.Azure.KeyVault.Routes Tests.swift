#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Microsoft_Azure_Key_Vault
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Delete.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Recover.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedSecrets.Recover.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.Versions.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.Versions.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.Restore.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.Restore.Create.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.GetSecretNameQuery.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.GetSecretNameQuery.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.Set.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.Set.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.Delete.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.GetSecretNameSecretVersion.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.GetSecretNameSecretVersion.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.Update.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.Update.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Secrets.Backup.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Secrets.Backup.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedKeys.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedKeys.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedKeys.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedKeys.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedKeys.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedKeys.Delete.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedKeys.Recover.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedKeys.Recover.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Attestation.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Attestation.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Set.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy.Set.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Versions.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Versions.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Restore.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Restore.Create.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.GetKeyName.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.GetKeyName.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Import.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Import.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Delete.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.GetKeyNameKeyVersion.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.GetKeyNameKeyVersion.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Update.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Update.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Decrypt.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Decrypt.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Encrypt.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Encrypt.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Release.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Release.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.SecureUnwrapKey.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.SecureUnwrapKey.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.SecureWrapKey.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.SecureWrapKey.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Sign.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Sign.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.UnwrapKey.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.UnwrapKey.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Verify.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Verify.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.WrapKey.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.WrapKey.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Backup.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Backup.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Create.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Create.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Keys.Rotate.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Keys.Rotate.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.RandomBytes.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.RandomBytes.Create.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge.Create.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge.Create.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Get.route", expected: 4) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Update.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Update.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Delete.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Delete.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Get.route", expected: 4) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Update.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Policy.Update.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Versions.List.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Versions.List.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Set.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Set.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Delete.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts.Delete.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Set.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Set.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Update.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Update.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Delete.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers.Delete.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Create.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Restore.Create.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.GetCertificateName.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.GetCertificateName.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Delete.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Delete.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.GetCertificateNameCertificateVersion.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.GetCertificateNameCertificateVersion.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Update.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Update.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Backup.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Backup.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Create.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Create.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Certificates.Import.route", expected: 3) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Certificates.Import.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Get.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Delete.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Delete.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Recover.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.DeletedCertificates.Recover.route)
            }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Pages.Secrets.List.route", expected: 1) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Pages.Secrets.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Pages.DeletedSecrets.List.route", expected: 1) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Pages.DeletedSecrets.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Pages.Keys.List.route", expected: 1) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Pages.Keys.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Pages.DeletedKeys.List.route", expected: 1) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Pages.DeletedKeys.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Pages.Certificates.List.route", expected: 1) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Pages.Certificates.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Pages.Issuers.List.route", expected: 1) { Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Pages.Issuers.List.route) }
            Self.record("MicrosoftAzureKeyVaultContracts.API.Pages.DeletedCertificates.List.route", expected: 1) {
                Benchmark.consume(MicrosoftAzureKeyVaultContracts.API.Pages.DeletedCertificates.List.route)
            }
        }
    }
#endif
