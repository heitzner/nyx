{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
   gcc
   gnumake
   clang-tools

  # GNOME Packages
   gnome-calculator
   gnome-builder
   gnome-boxes
   gnome-music
   gnome-text-editor
   gnome-notes
   gnome-tweaks
   gnome-extension-manager
   eog
   nautilus
   sushi
   gradia

  # Theme
   whitesur-gtk-theme
   whitesur-icon-theme
   whitesur-cursors

  # Stuff
   epson-escpr
   epsonscan2
   epson-escpr2
   vlc
   libva-utils
   ffmpeg-headless
   ffmpegthumbnailer
   bat
   tree
   btop
   gitFull
   ffmpeg-full
   gh
   nodejs_24
   nix-direnv
   rustc
   cargo
   rust-analyzer
   rustfmt
   clippy

   thunderbird
   discord
   brave-origin
   obs-studio
   vscodium-fhs
   spotify
   fastfetch
   ghostty
   localsend
   onlyoffice-desktopeditors
   starship
   msedit
   ];

  # User Packages
  users.users."hznr" = {
    isNormalUser = true;
    description = "Jael G.";
    extraGroups = [ "networkmanager" "wheel" "scanner" "lp" ];
  };

  # Fonts
  fonts.packages = with pkgs; [
    maple-mono.truetype
    maple-mono.NF
    nerd-fonts.martian-mono
    noto-fonts
    noto-fonts-color-emoji
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    inter
  ];

  # Vim
  programs.vim = {
        enable = true;
        defaultEditor = true;
        package = pkgs.vim-full;
  };

  # Git
  programs.git = {
  enable = true;
    config = {
      credential = {
        helper = "${pkgs.gh}/bin/gh auth git-credential";
        };
      };
  };

  # GNOME
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
  ];

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.gnome.core-apps.enable = false;

  # CUPS (Printing)
  services.printing = {
	enable = true;
	drivers = [ 
	    pkgs.epson-escpr
	    pkgs.cups-filters
            pkgs.ghostscript
    ];
  };

  # PipeWire (Sound Server)
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.epsonscan2 ];
  };

  # Explicitly disable programs
  programs.firefox.enable = false;
  programs.nano.enable = false;

}
