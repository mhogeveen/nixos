{ inputs, ... }:
{
  imports = [ inputs.iris.homeManagerModules.default ];

  # irisd, the daemon shells talk to instead of the compositor's own IPC, and
  # the `iris` command line client
  services.iris = {
    enable = true;
    # same reason as in hypridle.nix: mango-session.target starts once the
    # compositor is up and is restarted on every login
    systemdTarget = "mango-session.target";
  };
}
