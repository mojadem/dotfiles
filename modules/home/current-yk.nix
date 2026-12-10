{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellScriptBin "current-yk" ''
      set -o pipefail
      serial="$(
        ${pkgs.age-plugin-yubikey}/bin/age-plugin-yubikey --identity 2>/dev/null |
          ${pkgs.gawk}/bin/awk '/Serial:/ { gsub(/,/, "", $3); print $3 }' |
          ${pkgs.coreutils}/bin/sort -u
      )" || {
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
