{ config, pkgs, ... }:

let
  # TODO: workaround pending https://github.com/NixOS/nixpkgs/pull/604517
  passage = pkgs.passage.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace Makefile \
        --replace-fail '$(LIBDIR)/passage/platform.sh' '$(LIBDIR)/password-store/platform.sh'
    '';
  });
in
{
  imports = [ ./current-yk.nix ];

  home.packages = [
    pkgs.age-plugin-yubikey

    (pkgs.symlinkJoin {
      name = "passage";
      paths = [ passage ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/passage \
          --set PASSAGE_DIR "${config.xdg.dataHome}/passage" \
          --set PASSAGE_RECIPIENTS_FILE "${config.xdg.configHome}/passage/recipients" \
          --run '
            yk="$(current-yk)" || exit
            export PASSAGE_IDENTITIES_FILE="${config.xdg.configHome}/passage/identities-$yk"
          '
      '';
    })
  ];

  xdg.configFile."passage/identities-yk1".text = ''
    AGE-PLUGIN-YUBIKEY-1RM7YQQ5ZZCKQC8QFF8S6C
  '';

  xdg.configFile."passage/identities-yk2".text = ''
    AGE-PLUGIN-YUBIKEY-17MA5QQ5ZAQ3LEFCL3LYSM
  '';

  xdg.configFile."passage/recipients".text = ''
    age1yubikey1qtspdj9cyn92vkvffy4jplalqltmt2jket245va96khl2nyrd5hfj47re3s
    age1yubikey1qgskuvy5ceve0zjslpxc5eexws8ut7sa0ru8kg8l4m35wxr977ppw62gtte
  '';
}
