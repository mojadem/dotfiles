{
  config,
  pkgs,
  ...
}:

{
  imports = [
    ../../modules/home
    ../../modules/home/apps.nix
    ../../modules/home/email.nix
    ../../modules/home/torrent.nix
    ../../modules/home/programs/slstatus
  ];

  home.packages = with pkgs; [
    ente-desktop
    prismlauncher
  ];

  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;

    sway.enable = true;
    x11.enable = true;
    gtk.enable = true;
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    # Adopt default; was `true` in stateVersion < 26.05.
    setSessionVariables = false;

    desktop = "${config.home.homeDirectory}/desktop";
    documents = "${config.home.homeDirectory}/documents";
    download = "${config.home.homeDirectory}/downloads";
    music = "${config.home.homeDirectory}/music";
    pictures = "${config.home.homeDirectory}/pictures";
    videos = "${config.home.homeDirectory}/videos";

    # Point unused dirs to home.
    templates = config.home.homeDirectory;
    publicShare = config.home.homeDirectory;
  };
}
