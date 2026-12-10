{ config, lib, pkgs, ... }:
let
  # the session services that mango-session.target starts under mango
  # (hypridle.nix, wlsunset.nix, foot.nix, iris.nix); none of their units is
  # changed here. irisd picks its backend from CLOTHO_SOCKET, which clotho's
  # session script imports before it restarts the target
  services =
    lib.optional config.services.hypridle.enable "hypridle.service"
    ++ lib.optional config.services.wlsunset.enable "wlsunset.service"
    ++ lib.optional config.programs.foot.server.enable "foot.service"
    ++ lib.optional config.services.iris.enable "irisd.service";
in
{
  # the clotho compositor's counterpart of mango-session.target, restarted by
  # clotho's ~/.config/clotho/init.lua once WAYLAND_DISPLAY is imported (not
  # graphical-session.target, for the reason in hypridle.nix).
  #
  # the services stay PartOf mango-session.target; this target reaches them
  # from its own side. Wants starts them; PropagatesStopTo stops them when the
  # target stops, and on a restart of the target turns their start into a
  # restart, so a restart here behaves like restarting mango-session.target:
  # services left from an earlier session come back against clotho's display
  systemd.user.targets.clotho-session = {
    Unit = {
      Description = "clotho compositor session";
      Documentation = [ "man:systemd.special(7)" ];
      BindsTo = [ "graphical-session.target" ];
      Wants = [ "graphical-session-pre.target" ] ++ services;
      After = [ "graphical-session-pre.target" ];
      Before = services;
      PropagatesStopTo = services;
    };
  };

  home.packages = with pkgs; [
    xwayland-satellite
  ];
}
