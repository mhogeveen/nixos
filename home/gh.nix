{ ... }:
{
  programs.gh = {
    enable = true;
    # ssh for the repos gh clones, like the remotes already in use
    settings.git_protocol = "ssh";
  };
}
