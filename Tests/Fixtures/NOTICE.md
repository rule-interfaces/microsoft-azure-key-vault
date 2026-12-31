# Notice

`secrets.json`, `keys.json` and `certificates.json` in this folder are the descriptions of the Azure Key Vault
data plane, version 2026-04-01, copied unchanged from https://github.com/Azure/azure-rest-api-specs, the files
`specification/keyvault/data-plane/{Secrets,Keys,Certificates}/stable/2026-04-01/*.json` on `main`. The weekly update (`.github/workflows/update.yml`) copies them again, from the addresses in `source.json`, so the history of each file says when its copy was made.
A later version of the API stands in a folder of its own and is not taken by the update. They are licensed under the
MIT Licence, the text of which is in `LICENSE`, unchanged from there; the update stops when that text changes. The
examples that the tests read and write are the ones these descriptions named at commit
`569464e8c8b02ebd1b4d939f899508467528c696`.

The files were not changed by us. What we read differently is in `profile.json`, under `corrections`:

- The `api-version` query parameter is the fixed value `2026-04-01`, the version of these files.
- A secret, a key and a certificate can be read without a version, which gives the latest one. The files say so
  of the version parameter and state no such address.
- The `nextLink` of each list is followed by a call of its own (`pages`), which takes the address.
- What holds a secret is marked so, and does not show where a value is printed.
- A `base64url` value is written without padding, as the files' examples write it.
- Words that differ between the three files and change nothing (`x-ms-client-name`, `x-ms-enum`) are left out.
- The vendor's `Error` is the type `ErrorDetail`.
