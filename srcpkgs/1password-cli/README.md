This template is for a personal fork. It installs the upstream `op` binary as
`/usr/bin/op`, owned by `root:onepassword-cli` with mode 2755 (setgid). The group
name is required for desktop app integration; users do not need to join it.
The installation hook reapplies ownership and permissions on updates.

Enable restricted packages with `XBPS_ALLOW_RESTRICTED=yes` in `etc/conf`, then
build and install:

```sh
./xbps-src pkg 1password-cli
sudo xbps-install --repository=hostdir/binpkgs/nonfree 1password-cli
/usr/bin/op --version
```

The CLI can be used independently of the desktop app. For desktop integration,
install the `1password` package and enable **Settings > Developer > Integrate
with 1Password CLI** in the app. See the [upstream setup guide](https://www.1password.dev/cli/get-started).

An existing `~/bin/op` can take precedence over `/usr/bin/op` in `PATH`. Remove
the manually installed copy when switching to the package, or use `/usr/bin/op`
explicitly.

To update the template, change `version` and refresh the ZIP checksums for both
architectures. The bundled `op.sig` is verified against `op` using a checksummed
signing key, and the binary is installed without stripping. If the signing key
changes, verify its fingerprint before updating its checksum. The expected
fingerprint is `3FEF9748469ADBE15DA7CA80AC2D62742012EA22`.
