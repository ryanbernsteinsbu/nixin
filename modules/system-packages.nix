{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Core utilities
    zsh curl vim git stow wget unzip xclip

    # Terminal
    kitty

    # Build tools
    gcc gnumake
    clang clang-tools gdb
    cmake ninja pkg-config

    # Libraries
    libevent
    ncurses
    imagemagick imagemagick.dev

    # Lua + luarocks
    lua54 luarocks

    # Node + npm
    nodejs_20 nodePackages.npm

    # Python
    python3 python3.pkgs.pip

    # Window utilities
    rofi

    # X11 / Mesa development libraries
    mesa
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXcursor
    xorg.libxkbcommon
    xorg.libX11
    xorg.libXi

    # DBus
    dbus
  ];

  # Make Neovim the default editor
  programs.neovim.enable = true;
  programs.neovim.defaultEditor = true;
}

