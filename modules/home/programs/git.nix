{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Matt Dembiczak";
        email = "matt@dembiczak.net";
        signingKey = "matt@dembiczak.net";
      };
      init.defaultBranch = "main";
      commit.gpgSign = true;
      credential = {
        "https://github.com".helper = "!${pkgs.gh}/bin/gh auth git-credential";
        "https://gist.github.com".helper = "!${pkgs.gh}/bin/gh auth git-credential";
      };
    };

    ignores = [
      ".direnv"
      ".DS_Store"
      ".fdignore"
      ".ignore"
      ".kakrc"
    ];
  };
}
