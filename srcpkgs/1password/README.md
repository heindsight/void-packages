This template is for a personal fork. It intentionally uses the upstream group
names `onepassword` and `onepassword-mcp`, which the proprietary helpers require.
Users do not need to join these groups.

Enable restricted packages with `XBPS_ALLOW_RESTRICTED=yes` in `etc/conf`, then
build and install:

```sh
./xbps-src pkg 1password
sudo xbps-install --repository=hostdir/binpkgs/nonfree 1password
```

The package installs `/etc/runit/core-services/06-1password-dbus.sh`. On the next
boot, this creates `/run/dbus` with mode 0755 and root ownership before runit
starts dbus. The equivalent command in `/etc/rc.local` can then be removed.
For the current boot, it can also be run manually:

```sh
sudo install -m755 -o root -g root -d /run/dbus
```

XBPS manages the desktop entry, icons, helper permissions and polkit policy.
Use the package for subsequent updates instead of `~/bin/update_1password.sh`.
Custom browser entries in `/etc/1password/custom_allowed_browsers` are preserved.
The polkit policy is regenerated on installation/reconfiguration from the first
ten users with four-digit UIDs, matching the upstream installer.

The `op` CLI is available separately as [`1password-cli`](../1password-cli/README.md).
That package installs `/usr/bin/op` with the `onepassword-cli` group and setgid
permissions for desktop app integration.

To update the template, change `version` and refresh the archive and signature
checksums for both architectures. The signing key is also a checksummed distfile;
if it changes, verify its fingerprint before updating its checksum. The expected
fingerprint is `3FEF9748469ADBE15DA7CA80AC2D62742012EA22`.
