{ config, pkgs, lib, ... }:

let
  pkgs = import <nixos-unstable> {
    config = {
      allowUnfree = true;
    };
  };
in

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "aiko";
  home.homeDirectory = "/home/aiko";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
	btop
 	xray
   	sing-box
    	v2ray-geoip
    	v2ray-domain-list-community
    	gcc
    	gnumake
    	xorg.libX11
    	xorg.libXft
    	xorg.libXinerama
    	xorg.xinit
    	xorg.xorgserver
	alacritty
	sxhkd
	dmenu
	picom
	pciutils
	termius
	ollama

        # Utils
	rofi	
	feh
        lshw
        fastfetch
        pywal
        mpv
        xwinwrap
        arandr
        udiskie
  	clipmenu
  	clipnotify
  	xclip
	eww
	xdotool
	kdePackages.kdeconnect-kde
	flameshot
	zoxide
	cbonsai
  	xss-lock
  	xsecurelock
	python3

        # Apps
	v2rayn
 	obs-studio
        obsidian
        pavucontrol
        vesktop
        nautilus
	steam
        telegram-desktop
        code-cursor
        google-chrome

        # Fonts
        material-design-icons
        noto-fonts
        font-awesome
        lato
        liberation_ttf
        open-sans
        roboto
        jetbrains-mono
        monaspace
        anonymousPro
        fira-code
        fira-code-symbols
        material-design-icons
        nerd-fonts._0xproto
        nerd-fonts.droid-sans-mono
        comic-neue
        nerd-fonts.space-mono
        quicksand
    ];
  fonts.fontconfig.enable = true;

  home.pointerCursor = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 15;
  };
 
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "termius"
    "obsidian"
    "steam"
    "steam-unwrapped"
    "chrome"
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/aiko/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  xdg.dataFile = {
    # v2rayn
    "v2rayN/bin/sing_box/sing-box".source = "${pkgs.sing-box}/bin/sing-box";
    "v2rayN/bin/xray/xray".source = "${pkgs.xray}/bin/xray";
    "v2rayN/bin/geoip.dat".source = "${pkgs.v2ray-geoip}/share/v2ray/geoip.dat";
    "v2rayN/bin/geosite.dat".source = "${pkgs.v2ray-domain-list-community}/share/v2ray/geosite.dat";
  };
}
