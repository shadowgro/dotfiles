{
  programs.dconf.enable = true;

  home-manager.users.kirill = { pkgs, ... }: {

    gtk = {
      enable = true;
      colorScheme = "dark";
      theme = {
        name = "Orchis-Grey-Dark-Compact";
        package = pkgs.orchis-theme;
      };
      iconTheme = {
        name = "yet-another-monochrome-icon-set";
        package = pkgs.yamis;
      };
    };

    home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors-translucent;
      name = "Bibata_Ghost";
      size = 36;
      # gtk.enable = true;
      # x11.enable = true;
    };

    home.file = {
      ".config/gtk-3.0/gtk.css".text = ''
        @import 'colors.css';
        @import url("noctalia.css");

        window,
        menu,
        .menubar,
        /* tooltip, */
        popover.background,
        dialog,
        widget * > *,
        .titlebar          { background-color: rgba(44, 44, 44, 0.3); }

        selection,
        label selection,
        entry selection,
        textview text selection,
        *:selected {
          background-color: #333333;
          color: #ffffff;
        }

        menubar,
        .sidebar,
        treeview,
        toolbar,
        button,
        messagedialog,
        box,
        notebook,
        columnview,
        headerbar,
        frame,
        notebook,
        iconview,
        tab,
        header,
        filechooser        { background-color: transparent; }

        decoration,
        window decoration,
        .csd decoration,
        .solid-csd decoration {
          box-shadow: none;
          margin: 0;
        }

        decoration:backdrop,
        window decoration:backdrop {
          box-shadow: none;
        }
      '';

      ".config/gtk-4.0/gtk.css".text = ''
        @import 'colors.css';
        @import url("noctalia.css");

        window,
        revealer *,
        dialog { background-color: rgba(44, 44, 44, 0.3); }

        .content-pane,
        .sidebar-pane,
        .titlebar,
        .sidebar,
        treeview,
        toolbar,
        list,
        messagedialog,
        notebook,
        columnview,
        iconview,
        tab,
        header,
        headerbar,
        frame,
        banner *,
        filechooser,
        stack { background-color: transparent; }
      '';
    };
  };

  home-manager.users.root = { pkgs, ... }: {
    home.stateVersion = "26.05";
    gtk = {
      enable = true;
      theme = {
        name = "Orchis-Grey-Dark-Compact";
        package = pkgs.orchis-theme;
      };
    };
  };

  system.activationScripts.copyConfigsForRoot = {
    text = ''
      mkdir -p /root/.config
      if [ -d /home/kirill/.config/gtk-3.0 ]; then
        cp -r /home/kirill/.config/gtk-3.0 /root/.config/
      fi
    '';
    deps = [];
  };
}
