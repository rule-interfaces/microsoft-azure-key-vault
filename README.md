# microsoft-azure-key-vault

An unofficial interface for the Microsoft API. Not affiliated with or endorsed by Microsoft.

A Swift interface to the Azure Key Vault API: secrets, keys and certificates.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/microsoft-azure-key-vault", branch: "main")`
- `.product(name: "Microsoft Azure Key Vault", package: "microsoft-azure-key-vault")`
- `.product(name: "Microsoft Azure Key Vault HTTP Client", package: "microsoft-azure-key-vault")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Microsoft Azure Key Vault Test Support", package: "microsoft-azure-key-vault")`

## Products

- `Microsoft Azure Key Vault` (library)
- `Microsoft Azure Key Vault HTTP Client` (library)
- `Microsoft Azure Key Vault Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `MicrosoftAzureKeyVaultContracts.API.Certificates`

- `list(_:)`: `GET /certificates?api-version=2026-04-01`
- `get(certificateName:)`: `GET /certificates/{certificateName}?api-version=2026-04-01`
- `delete(certificateName:)`: `DELETE /certificates/{certificateName}?api-version=2026-04-01`
- `get(certificateName:certificateVersion:)`: `GET /certificates/{certificateName}/{certificateVersion}?api-version=2026-04-01`
- `update(certificateName:certificateVersion:_:)`: `PATCH /certificates/{certificateName}/{certificateVersion}?api-version=2026-04-01`
- `backup(certificateName:)`: `POST /certificates/{certificateName}/backup?api-version=2026-04-01`
- `create(certificateName:_:)`: `POST /certificates/{certificateName}/create?api-version=2026-04-01`
- `import(certificateName:_:)`: `POST /certificates/{certificateName}/import?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Certificates.Contacts`

- `get()`: `GET /certificates/contacts?api-version=2026-04-01`
- `set(_:)`: `PUT /certificates/contacts?api-version=2026-04-01`
- `delete()`: `DELETE /certificates/contacts?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Certificates.Issuers`

- `list(_:)`: `GET /certificates/issuers?api-version=2026-04-01`
- `get(issuerName:)`: `GET /certificates/issuers/{issuerName}?api-version=2026-04-01`
- `set(issuerName:_:)`: `PUT /certificates/issuers/{issuerName}?api-version=2026-04-01`
- `update(issuerName:_:)`: `PATCH /certificates/issuers/{issuerName}?api-version=2026-04-01`
- `delete(issuerName:)`: `DELETE /certificates/issuers/{issuerName}?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Certificates.Pending`

- `get(certificateName:)`: `GET /certificates/{certificateName}/pending?api-version=2026-04-01`
- `update(certificateName:_:)`: `PATCH /certificates/{certificateName}/pending?api-version=2026-04-01`
- `delete(certificateName:)`: `DELETE /certificates/{certificateName}/pending?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Certificates.Pending.Merge`

- `create(certificateName:_:)`: `POST /certificates/{certificateName}/pending/merge?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Certificates.Policy`

- `get(certificateName:)`: `GET /certificates/{certificateName}/policy?api-version=2026-04-01`
- `update(certificateName:_:)`: `PATCH /certificates/{certificateName}/policy?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Certificates.Restore`

- `create(_:)`: `POST /certificates/restore?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Certificates.Versions`

- `list(certificateName:_:)`: `GET /certificates/{certificateName}/versions?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.DeletedCertificates`

- `list(_:)`: `GET /deletedcertificates?api-version=2026-04-01`
- `get(certificateName:)`: `GET /deletedcertificates/{certificateName}?api-version=2026-04-01`
- `delete(certificateName:)`: `DELETE /deletedcertificates/{certificateName}?api-version=2026-04-01`
- `recover(certificateName:)`: `POST /deletedcertificates/{certificateName}/recover?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.DeletedKeys`

- `list(_:)`: `GET /deletedkeys?api-version=2026-04-01`
- `get(keyName:)`: `GET /deletedkeys/{keyName}?api-version=2026-04-01`
- `delete(keyName:)`: `DELETE /deletedkeys/{keyName}?api-version=2026-04-01`
- `recover(keyName:)`: `POST /deletedkeys/{keyName}/recover?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.DeletedSecrets`

- `list(_:)`: `GET /deletedsecrets?api-version=2026-04-01`
- `get(secretName:)`: `GET /deletedsecrets/{secretName}?api-version=2026-04-01`
- `delete(secretName:)`: `DELETE /deletedsecrets/{secretName}?api-version=2026-04-01`
- `recover(secretName:)`: `POST /deletedsecrets/{secretName}/recover?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Keys`

- `list(_:)`: `GET /keys?api-version=2026-04-01`
- `get(keyName:)`: `GET /keys/{keyName}?api-version=2026-04-01`
- `import(keyName:_:)`: `PUT /keys/{keyName}?api-version=2026-04-01`
- `delete(keyName:)`: `DELETE /keys/{keyName}?api-version=2026-04-01`
- `get(keyName:keyVersion:)`: `GET /keys/{keyName}/{keyVersion}?api-version=2026-04-01`
- `update(keyName:keyVersion:_:)`: `PATCH /keys/{keyName}/{keyVersion}?api-version=2026-04-01`
- `decrypt(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/decrypt?api-version=2026-04-01`
- `encrypt(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/encrypt?api-version=2026-04-01`
- `release(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/release?api-version=2026-04-01`
- `secureUnwrapKey(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/secureunwrapkey?api-version=2026-04-01`
- `secureWrapKey(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/securewrapkey?api-version=2026-04-01`
- `sign(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/sign?api-version=2026-04-01`
- `unwrapKey(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/unwrapkey?api-version=2026-04-01`
- `verify(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/verify?api-version=2026-04-01`
- `wrapKey(keyName:keyVersion:_:)`: `POST /keys/{keyName}/{keyVersion}/wrapkey?api-version=2026-04-01`
- `backup(keyName:)`: `POST /keys/{keyName}/backup?api-version=2026-04-01`
- `create(keyName:_:)`: `POST /keys/{keyName}/create?api-version=2026-04-01`
- `rotate(keyName:)`: `POST /keys/{keyName}/rotate?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Keys.Attestation`

- `get(keyName:keyVersion:)`: `GET /keys/{keyName}/{keyVersion}/attestation?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Keys.Restore`

- `create(_:)`: `POST /keys/restore?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Keys.RotationPolicy`

- `get(keyName:)`: `GET /keys/{keyName}/rotationpolicy?api-version=2026-04-01`
- `set(keyName:_:)`: `PUT /keys/{keyName}/rotationpolicy?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Keys.Versions`

- `list(keyName:_:)`: `GET /keys/{keyName}/versions?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Pages.Certificates`

- `list(url:)`: `GET`, route not read

### `MicrosoftAzureKeyVaultContracts.API.Pages.DeletedCertificates`

- `list(url:)`: `GET`, route not read

### `MicrosoftAzureKeyVaultContracts.API.Pages.DeletedKeys`

- `list(url:)`: `GET`, route not read

### `MicrosoftAzureKeyVaultContracts.API.Pages.DeletedSecrets`

- `list(url:)`: `GET`, route not read

### `MicrosoftAzureKeyVaultContracts.API.Pages.Issuers`

- `list(url:)`: `GET`, route not read

### `MicrosoftAzureKeyVaultContracts.API.Pages.Keys`

- `list(url:)`: `GET`, route not read

### `MicrosoftAzureKeyVaultContracts.API.Pages.Secrets`

- `list(url:)`: `GET`, route not read

### `MicrosoftAzureKeyVaultContracts.API.RandomBytes`

- `create(_:)`: `POST /rng?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Secrets`

- `list(_:)`: `GET /secrets?api-version=2026-04-01`
- `get(secretName:_:)`: `GET /secrets/{secretName}?api-version=2026-04-01`
- `set(secretName:_:)`: `PUT /secrets/{secretName}?api-version=2026-04-01`
- `delete(secretName:)`: `DELETE /secrets/{secretName}?api-version=2026-04-01`
- `get(secretName:secretVersion:_:)`: `GET /secrets/{secretName}/{secretVersion}?api-version=2026-04-01`
- `update(secretName:secretVersion:_:)`: `PATCH /secrets/{secretName}/{secretVersion}?api-version=2026-04-01`
- `backup(secretName:)`: `POST /secrets/{secretName}/backup?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Secrets.Restore`

- `create(_:)`: `POST /secrets/restore?api-version=2026-04-01`

### `MicrosoftAzureKeyVaultContracts.API.Secrets.Versions`

- `list(secretName:_:)`: `GET /secrets/{secretName}/versions?api-version=2026-04-01`

## Laws

- `Microsoft.Azure.KeyVault.API.Laws.reads(_:)`

## Left out

- Managed HSM's administration and security domain APIs, and every preview version.
- A vault's address is yours to give: `vault` is the address Azure shows for it. The token is yours to get from Microsoft Entra, for `https://vault.azure.net/.default`.

## Notice

The descriptions in `Tests/Fixtures` are Microsoft's and keep their own licence (MIT, `Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. This package is independent of Microsoft.
