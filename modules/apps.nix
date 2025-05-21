{ pkgs, ...}: {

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
    git
    neovim
    eza
    vivid
    tmux
    tree
    rustup
    cmake
    vscodium
    iterm2
    glow
    ripgrep
    sketchybar
    jankyborders
  ];

  # The apps installed by homebrew are not managed by nix, and not reproducible!
  # But on macOS, homebrew has a much larger selection of apps than nixpkgs, especially for GUI apps!
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      # 'zap': uninstalls all formulae(and related files) not listed here.
      # cleanup = "zap";
    };

    taps = [
      "homebrew/services"

      # SF Mono
      "shaunsingh/SFMono-Nerd-Font-Ligaturized"

      # For borders and status bar
      "FelixKratz/formulae"

    ];

    # `brew install`
    brews = [
      "wget"
      "curl"
      "powerlevel10k"
      "fzf"
      "nvm"
      "jq"
      "gh"

    ];

    # `brew install --cask`
    casks = [
      "alacritty"
      "google-chrome"
      "firefox"
      "nikitabobko/tap/aerospace"
      "discord"
      "slack"
      "spotify"

      "font-sf-mono-nerd-font-ligaturized"
      "font-noto-sans-symbols-2"
      "font-jetbrains-mono-nerd-font"
      "font-ubuntu-mono-nerd-font"
      "font-lilex-nerd-font"
    ];
  };
}
