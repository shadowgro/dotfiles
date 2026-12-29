{ pkgs, stable, ... }:

{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [

    wineWow64Packages.stable
    # wine-d2d1
    winetricks

    keepassxc
    # libreoffice-qt
    qbittorrent
    mpv
    inkscape
    tor-browser
    telegram-desktop
    hyprpicker
    file-roller

    #CLI
    # fresh-editor
    rar
    unrar
    yazi
    fzf
    eza
    btop
    bat
    git
    dix
    ntfs3g # flash-drive care
    timr-tui
    tealdeer
    stable.yandex-disk
    # hashdeep
    rom
    zapret2
  ];
}
