{ user, ... }:

{
  # Determinate already manages the Nix daemon, so nix-darwin shouldn't.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin"; # use x86_64-darwin for Intel CPU

  system.primaryUser = user;
  users.users.${user} = {
    home = "/Users/${user}";
  };
  system.stateVersion = 6;
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;          # fast key repeat
      InitialKeyRepeat = 15;  # short delay before repeat
      _HIHideMenuBar = true;  # auto-hide the menu bar
      AppleShowAllExtensions = true;
    };
    dock.autohide = true;
    finder.FXPreferredViewStyle = "Nlsv";  # list view by default
    finder.CreateDesktop = false;          # clean desktop
    trackpad.Clicking = true;              # tap to click
  };
  nix-homebrew = {
    enable = true;
    inherit user;
    # This machine already had Homebrew installed outside of nix-homebrew.
    # Migrate that install in place instead of uninstalling it.
    autoMigrate = true;
  };
  homebrew = {
    enable = true;
    onActivation.cleanup = "zap";  # remove anything not listed here
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force" ];
    brews = [
      "herdr"
      # preserved from this machine's existing Homebrew leaves, so the
      # "zap" cleanup above doesn't remove them on first rebuild
      "ffmpeg"
      "gh"
      "gitleaks"
      "jpeg"
      "llama.cpp"
      "node"
      "pipx"
      "postgresql@16"
      "uv"
      "watchman"
      # ripgrep intentionally omitted: home.nix already provides it via Nix
    ];
    casks = [
      "wezterm"
      "claude-code"
      "android-commandlinetools"
      "android-studio"
      "raspberry-pi-imager"
    ];
  };
}
