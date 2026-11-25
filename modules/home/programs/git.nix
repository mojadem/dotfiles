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
      user.useConfigOnly = true; # Prefer creating commits through jj config.
      init.defaultBranch = "main";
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
