{ pkgs, ... }:

{
  services.xserver.enable = true;

  programs.hyprland = {
    enable = true;
    withUWSM = true; # recommended for most users
    xwayland.enable = true; # Xwayland can be disabled.
  };

  environment.systemPackages = [
    (pkgs.writeShellScriptBin "hypr-unscratch" ''
        ws=$(hyprctl monitors -j | ${pkgs.jq}/bin/jq '.[] | select(.focused) | .activeWorkspace.id')
        addr=$(hyprctl clients -j | ${pkgs.jq}/bin/jq -r '
          [.[] | select(.workspace.name == "special:magic")]
          | sort_by(.focusHistoryID) | .[0].address // empty')
        [ -n "$addr" ] && hyprctl dispatch "hl.dsp.window.move({ workspace = $ws, follow = true, window = \"address:$addr\" })"
    '')
  ];

  home-manager.users.kirill = { config, ... }: {
    xdg.configFile = {
      "hypr/hyprland.lua".source =
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/.dotfiles/modules/hyprland/hyprland.lua";

      "hypr/config".source =
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/.dotfiles/modules/hyprland/config";

    };

    wayland.windowManager.hyprland.systemd.enable = false;

  };
}
