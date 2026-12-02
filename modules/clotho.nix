# the clotho compositor as a second login session in ly, next to mango.
# everything clotho needs from the system is in this file: to remove it, delete
# the file, its line in flake.nix's module list, and the `clotho` input there;
# its user session target lives in home/clotho.nix (and its line in home/default.nix)
{ pkgs, inputs, ... }:
let
  clotho = inputs.clotho.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  # the package carries share/wayland-sessions/clotho.desktop
  services.displayManager.sessionPackages = [ clotho ];

  # also on PATH, for `clotho --write-config` and nested runs
  environment.systemPackages = [ clotho ];

  # XDG_CURRENT_DESKTOP is "clotho" in that session, so the portals look for
  # their own section: the mango module's choices plus the strata file chooser
  # (hosts/common.nix), written out, since referring to
  # config.xdg.portal.config.mango from here recurses
  xdg.portal.config.clotho = {
    default = [ "gtk" ];
    "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
    "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
    "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
    "org.freedesktop.impl.portal.Inhibit" = [ ];
    "org.freedesktop.impl.portal.FileChooser" = [
      "strata"
      "gtk"
    ];
  };
}
