{ pkgs, ... }:

{
  programs.ssh = {
    enable = true;
    package = pkgs.openssh;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        IdentityAgent = "none";
        IdentityFile = [
          "~/.ssh/id_ed25519_sk_yk1"
          "~/.ssh/id_ed25519_sk_yk2"
        ];
      };

      "hetzner" = {
        HostName = "5.161.176.191";
        User = "root";
      };
    };
  };
}
