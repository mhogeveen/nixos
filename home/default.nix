{ ... }:
{
  imports = [
    ./aoide.nix
    ./btop.nix
    ./clotho.nix
    ./cursor.nix
    ./delta.nix
    ./eza.nix
    ./foot.nix
    ./fzf.nix
    ./gh.nix
    ./git.nix
    ./gpg.nix
    ./gtk.nix
    ./hypridle.nix
    ./iris.nix
    ./lazygit.nix
    ./librewolf.nix
    ./mango.nix
    ./neovim.nix
    ./packages.nix
    ./satty.nix
    ./sops.nix
    ./strata.nix
    ./wlsunset.nix
    ./yazi.nix
    ./zoxide.nix
    ./zsh.nix
  ];

  # home.username and home.homeDirectory come from users.users (the home-manager
  # NixOS module sets them), so the name lives only in modules/user.nix

  home.stateVersion = "26.05";
}
