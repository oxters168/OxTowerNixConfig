{ pkgs, ... }:

{
    config = {
        # Enable the X11 windowing system.
        services.xserver.enable = true;

        # Enable the GNOME Desktop Environment.
        services.xserver.displayManager.gdm.enable = true;
        services.xserver.desktopManager.gnome.enable = true;

        # Enable auto login
        services.displayManager.autoLogin.enable = true;
		services.displayManager.autoLogin.user = "oxters168";
        # In order to not be auto logged out after auto logging in, these two need to be disabled
        systemd.services."getty@tty1".enable = false;
        systemd.services."autovt@tty1".enable = false;
        # Enable gnome keyring
        security.pam.services.gdm.enableGnomeKeyring = true;
        services.gnome.gnome-keyring.enable = true;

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

        programs.gnupg = {
            agent = {
                enable = true;
                # pinentryFlavor = "gnome3";
            };
        };
        
        programs.dconf.enable = true;
    };
}