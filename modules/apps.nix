{
  pkgs,
  lib,
  allowed-free-packages,
  ...
}: {
  ##########################################################################
  #
  #  Install all apps and packages here.
  #
  #  NOTE: Your can find all available options in:
  #    https://daiderd.com/nix-darwin/manual/index.html
  #
  ##########################################################################

  # Install packages from nix's official package repository.
  #
  # The packages installed here are available to all users, and are reproducible across machines, and are rollbackable.
  # But on macOS, it's less stable than homebrew.
  #
  # Related Discussion: https://discourse.nixos.org/t/darwin-again/29331
  environment.systemPackages = with pkgs; [
    # essential
    git
    neovim
    ripgrep
    google-chrome
    spotify

    slack
    discord

    # window management and status bar
    aerospace
    sketchybar
    jankyborders

    # build tools
    rustup
    cmake

    # text editors
    vscodium

    # utilities
    glow
    wget
    curl
    fzf
    jq
    gh
    tree
    eza
    vivid
    reaper

    # spaced repetition
    mochi

    # python package management
    uv
  ];

  # Currently, macOS applications installed via nix do not show up
  # on spotlight as they are not copied directly into /Applications.
  # There is a change downstream for this:
  #     https://github.com/nix-darwin/nix-darwin/pull/1396/files
  #
  # Until then, manually copying the files from 'Nix Apps' -> Applications
  # will have to do. List of manually copied apps:
  #   - Reaper

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) allowed-free-packages;

  # The apps installed by homebrew are not managed by nix, and not reproducible!
  # But on macOS, homebrew has a much larger selection of apps than nixpkgs, especially for GUI apps!
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      # 'zap': uninstalls all formulae(and related files) not listed here.
      cleanup = "zap";
    };

    taps = [

      # SF Mono
      "shaunsingh/SFMono-Nerd-Font-Ligaturized"

      # For borders and status bar
      "FelixKratz/formulae"
    ];

    # `brew install`
    brews = [
      "nvm"
      "powerlevel10k"
    ];

    # `brew install --cask`
    casks = [
      "alacritty" # using the nix variant causes missing terminfo issue
      "firefox" # unfortunately we need to use this as the linux distro does not support passkey natively
      "microsoft-teams" # only old school teams is available on nix which has been deprecated
      "font-sf-mono-nerd-font-ligaturized"
      "font-noto-sans-symbols-2"
      "font-jetbrains-mono-nerd-font"
      "font-ubuntu-mono-nerd-font"
      "font-lilex-nerd-font"
    ];
  };
}
