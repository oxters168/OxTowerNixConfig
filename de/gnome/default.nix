{ pkgs, lib, ... }:

{
  config = {
    # Enable the X11 windowing system.
    # services.xserver.enable = true;

    # Enable the GNOME Desktop Environment.
    services.displayManager.gdm.enable = true;
    services.displayManager.gdm.wayland = true;
    services.desktopManager.gnome.enable = true;

    # Enable auto login
    services.displayManager.autoLogin.enable = true;
    services.displayManager.autoLogin.user = "oxters168";
    # In order to not be auto logged out after auto logging in, these two need to be disabled
    systemd.services."getty@tty1".enable = false;
    systemd.services."autovt@tty1".enable = false;
    # Enable gnome keyring
    security.pam.services.gdm.enableGnomeKeyring = true;
    security.pam.services.gdm-password.enableGnomeKeyring = true;
    services.gnome.gnome-keyring.enable = true;

    # https://github.com/NixOS/nixpkgs/issues/149812
    # https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-3647060694
    # To fix this error: Settings schema 'org.gtk.Settings.FileChooser' is not installed
    environment.extraInit = ''
      export XDG_DATA_DIRS="$XDG_DATA_DIRS:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    '';

    # Remove XTerm
    services.xserver.excludePackages = [ pkgs.xterm ];

    environment.gnome.excludePackages = (with pkgs; [
      gnome-photos
      gnome-tour
      gedit # text editor
      cheese # webcam tool
      gnome-music
      epiphany # web browser
      geary # email reader
      gnome-characters
      tali # poker game
      iagno # go game
      hitori # sudoku game
      atomix # puzzle game
      yelp # Help view
      gnome-contacts
      gnome-initial-setup
    ]);

    environment.systemPackages = with pkgs; [
      gnome-tweaks
    ];

    # https://github.com/NixOS/nixpkgs/issues/195936#issuecomment-1278954466
    # fix issue with audio/video properties not working
    environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
      pkgs.gst_all_1.gst-plugins-good
      pkgs.gst_all_1.gst-plugins-bad
      pkgs.gst_all_1.gst-plugins-ugly
      pkgs.gst_all_1.gst-plugins-base
    ];

    programs.gnupg = {
      agent = {
        enable = true;
        # pinentryFlavor = "gnome3";
      };
    };
    
    programs.dconf.enable = true;
  };
}