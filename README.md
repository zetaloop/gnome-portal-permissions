# GNOME Portal Permissions

Configure screen sharing, remote input and clipboard access in **Settings → Privacy & Security → Sharing & Remote Control**.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="screenshots/dark.png" />
    <img src="screenshots/light.png" width="546" alt="Screen Sharing set to Always Allow, Remote Control to Ask as Needed, and Clipboard Sharing to Always Deny" />
  </picture>
</p>

## When will GNOME still ask?

Policies apply to new requests through GNOME’s ScreenCast and RemoteDesktop portals. All three default to **Ask as Needed**, which honors remembered choices. **Always Deny** overrides previous grants.

With **Always Allow**, GNOME shares the current primary display if it can’t restore a previous selection. The chooser still opens when there’s no primary display or the app requires a specific window or a new virtual display.

If an app requests all three permissions together, leaving just one on **Ask as Needed** can trigger a prompt for the whole session.

## Installation

Built with `xdg-desktop-portal-gnome` 51.0 and `gnome-control-center` 51.1. The Settings page requires the GSettings schema from the patched portal.

### NixOS

Add the flake input and enable the overlay in your NixOS configuration. Both packages come from your pinned nixpkgs.

```nix
inputs.gnome-portal-permissions.url = "github:zetaloop/gnome-portal-permissions";
```

```nix
nixpkgs.overlays = [ inputs.gnome-portal-permissions.overlays.default ];
```

### Other distributions

Apply the patches to the unpacked sources before running your distribution’s package builds.

```sh
patch -d xdg-desktop-portal-gnome-51.0 -p1 < xdg-desktop-portal-gnome.patch
patch -d gnome-control-center-51.1 -p1 < gnome-control-center.patch
```

Install both packages and log out and back in.

## GSettings

The `org.gnome.portal.sharing` keys `screen-sharing`, `remote-control` and `clipboard-sharing` take unsigned integers. Use `0` for Always Deny, `1` for Ask as Needed or `2` for Always Allow.

```sh
gsettings list-recursively org.gnome.portal.sharing
gnome-control-center privacy portal-permissions
```
