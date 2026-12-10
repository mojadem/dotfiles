{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellScriptBin "current-yk" ''
      serial="$(${pkgs.yubikey-manager}/bin/ykman list --serials)" || {
        echo 'current-yk: failed to list YubiKeys' >&2
        exit 1
      }

      if [[ -z "$serial" || "$serial" == *$'\n'* ]]; then
        echo 'current-yk: connect exactly one YubiKey' >&2
        exit 1
      fi

      case "$serial" in
        37813278)
          echo yk1
          ;;
        37813238)
          echo yk2
          ;;
        *)
          echo "current-yk: unknown YubiKey: $serial" >&2
          exit 1
          ;;
      esac
    '')
  ];
}
