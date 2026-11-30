{ pkgs, ... }:

{
  # imports = [
  #   inputs.noctalia.nixosModules.default
  # ];

  programs.noctalia.enable = true;

  services.xserver.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 36;
      keyboard = {
        layout = "us";
        numlock = true;
      };
      appearance = {
        hide_logo = true;
        # wallpaper = {
        #   path = "/var/lib/noctalia-greeter/blurred-image.png";
        #   fill_mode = "crop"; # center | crop | fit | stretch | repeat
        # };
      };
    };
    cursorTheme = {
      package = pkgs.bibata-cursors-translucent;
      name = "Bibata_Ghost";
    };
  };

  environment.systemPackages = [
    (pkgs.writeShellScriptBin "idle-behaviors" ''
        FILE="$HOME/.dotfiles/modules/noctalia/settings.toml"

        case "$(powerprofilesctl get 2>/dev/null)" in
            performance|balanced)
                IDLE=300.0; LOCK=360.0; SUSPEND=600.0 ;;
            power-saver)
                IDLE=150.0; LOCK=180.0; SUSPEND=300.0 ;;
            *)
                exit 1 ;;
        esac

        VALUES="idle.behavior.idle-behavior=$IDLE;idle.behavior.lock=$LOCK;idle.behavior.suspend=$SUSPEND"

        tmp="$(mktemp)"

        awk -v map="$VALUES" '
            BEGIN {
                n = split(map, pairs, ";")
                for (i = 1; i <= n; i++) {
                    split(pairs[i], kv, "=")
                    values[kv[1]] = kv[2]
                }
            }
            /^[[:space:]]*\[/ {
                name = $0
                sub(/^[[:space:]]*\[+[[:space:]]*/, "", name)
                sub(/[[:space:]]*\]+.*$/, "", name)
                current = (name in values) ? name : ""
            }
            current != "" && /^[[:space:]]*timeout[[:space:]]*=/ {
                sub(/=.*/, "= " values[current])
            }
            { print }
        ' "$FILE" > "$tmp" && cat "$tmp" > "$FILE"

        rm -f "$tmp"
    '')
  ];

  home-manager.users.kirill = { config, ... }: {
    home.file = {
      ".local/state/noctalia/settings.toml".source =
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/.dotfiles/modules/noctalia/settings.toml";
      ".config/noctalia/palettes".source =
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/.dotfiles/modules/noctalia/palettes";
    };
  };
}
