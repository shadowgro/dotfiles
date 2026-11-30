{ pkgs, ... }:

{
  home-manager.users.kirill = { config, ... }: {
    home.file = {
      # ".config/REAPER".source =
      #   config.lib.file.mkOutOfStoreSymlink
      #     "${config.home.homeDirectory}/.dotfiles/modules/reaper/REAPER";

      ".wine/drive_c/users/kirill/AppData/Roaming/REAPER".source =
        config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/.dotfiles/modules/reaper/REAPER";

      ".config/REAPER" = {
        source = pkgs.symlinkJoin {
          name = "reaper-userplugins";
          paths = [
            pkgs.reaper-sws-extension
            pkgs.reaper-reapack-extension
          ];
        };
        recursive = true;
      };

      ".local/share/applications/REAPER(WINE).desktop".text = ''
          [Desktop Entry]
          Name=REAPER (WINE)
          Exec=env WINEPREFIX=/home/kirill/.wine reaper-wine
          Type=Application
          MimeType=application/x-reaper-project
          StartupNotify=true
          Path=/home/kirill/.wine/drive_c/ProgramData/Microsoft/Windows/Start Menu/Programs/REAPER (x64)
          Icon=cockos-reaper
          StartupWMClass=reaper.exe
        '';
    };
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # stable.reaper
    yabridge
    yabridgectl

    (callPackage ./_reaper_wrapped/_reaper_wrapped.nix { })

    (pkgs.writeShellScriptBin "reaper-wine" ''
      if [ -z "$1" ]
        then
          nvidia-offload wine "/home/kirill/.wine/drive_c/Program Files/REAPER (x64)/reaper.exe"
        else
          nvidia-offload wine "/home/kirill/.wine/drive_c/Program Files/REAPER (x64)/reaper.exe" "$(winepath -w "$1")"
      fi
    '')

    # (pkgs.symlinkJoin {
    #   name = "reaper-nvidia-gtk";
    #   paths = [
    #     pkgs.reaper
    #     (pkgs.writeShellScriptBin "reaper" ''
    #       export LD_LIBRARY_PATH="${lib.makeLibraryPath [ pkgs.gtk3 ]}:''${LD_LIBRARY_PATH:-}"
    #       export XDG_DATA_DIRS="${pkgs.gtk3}/share:${pkgs.gnome-themes-extra}/share:${pkgs.adwaita-icon-theme}/share:''${XDG_DATA_DIRS:-}"
    #       exec /run/current-system/sw/bin/nvidia-offload ${pkgs.reaper}/bin/reaper "$@"
    #     '')
    #   ];
    # })
#
#
#     (pkgs.symlinkJoin {
#       name = "reaper-with-gtk";
#       paths = [ pkgs.reaper ];
#       buildInputs = [ pkgs.makeWrapper ];
#       postBuild = ''
#         wrapProgram $out/bin/reaper \
#           --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.gtk3 ]}" \
#           --prefix XDG_DATA_DIRS : "${pkgs.gtk3}/share:${pkgs.gnome-themes-extra}/share:${pkgs.adwaita-icon-theme}/share" \
#           --set GTK_THEME "Adwaita:dark"
#       '';
#     })

  ];
}
