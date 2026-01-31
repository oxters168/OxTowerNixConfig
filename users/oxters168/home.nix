# source: https://hoverbear.org/blog/declarative-gnome-configuration-in-nixos/
{ pkgs, lib, ... }:

{
    home.username = "oxters168";
    home.homeDirectory = "/home/oxters168";

    programs.home-manager.enable = true;
    home.stateVersion = "23.05";

    home.packages = with pkgs; [
        gnomeExtensions.native-window-placement
        gnomeExtensions.dash-to-dock
        gnomeExtensions.vitals
        gnomeExtensions.no-overview
    ];

    home.sessionVariables = {
        BROWSER = "${pkgs.firefox}/bin/firefox";
    };

    xdg.mimeApps = {
        enable = true;
        defaultApplications = {
            "application/xhtml+xml" = "firefox.desktop";
            "text/html" = "firefox.desktop";
            "text/xml" = "firefox.desktop";
            "x-scheme-handler/ftp" = "firefox.desktop";
            "x-scheme-handler/http" = "firefox.desktop";
            "x-scheme-handler/https" = "firefox.desktop";
        };
    };

    # to get a list of current preferences, use:
    # dconf dump / > dconf.settings
    dconf.settings = with lib.gvariant; {
        "org/gnome/shell" = {
            disable-user-extensions = false;
            disabled-extensions = "disabled";
            # to see a list of installed extensions:
            # gnome-extensions list
            enabled-extensions = with pkgs; [
                gnomeExtensions.native-window-placement.extensionUuid
                gnomeExtensions.dash-to-dock.extensionUuid
                gnomeExtensions.vitals.extensionUuid
                gnomeExtensions.no-overview.extensionUuid
            ];
            # where to find .desktop files
            # /run/current-system/sw/share/applications/
            # /etc/profiles/per-user/<user-name>/share/applications/
            favorite-apps = [
                "firefox.desktop"
                "org.gnome.Console.desktop"
                "org.godotengine.Godot4.6.desktop"
                "code.desktop"
                "org.godotengine.Godot4.desktop"
                "blender.desktop"
                "org.inkscape.Inkscape.desktop"
                "gimp.desktop"
                "aseprite.desktop"
                "obsidian.desktop"
                "discord.desktop"
                "org.telegram.desktop.desktop"
                "org.gnome.Nautilus.desktop"
            ];
            had-bluetooth-devices-setup = true;
        };
        "org/gnome/desktop/interface" = {
            clock-format = "12h";
            clock-show-weekday = true;
            color-scheme = "prefer-dark";
            enable-hot-corners = false;
            show-battery-percentage = true;
        };
        "org/gnome/desktop/wm/keybindings" = {
            activate-window-menu = "disabled";
            toggle-message-tray = "disabled";
            close = ["<Super>q"];
            minimize = ["<Super>comma"];
        };
        "org/gnome/desktop/wm/preferences" = {
            button-layout = "appmenu:minimize,close";
            num-workspaces = 2;
        };
        "org/gnome/desktop/session" = {
            idle-delay = mkUint32 0;
        };
        "org/gnome/settings-daemon/plugins/power" = {
            idle-dim = false;
            power-button-action = "interactive";
            sleep-inactive-ac-type = "nothing";
            sleep-inactive-battery-type = "nothing";
        };
        "org/gnome/desktop/screensaver" = {
            lock-enabled = false;
        };
        "org/gnome/desktop/background" = {
            picture-options = "zoom";
            picture-uri = "file:///etc/nixos/users/oxters168/media/background.jpg";
            picture-uri-dark = "file:///etc/nixos/users/oxters168/media/background.jpg";
        };
        "org/gnome/desktop/notifications" = {
            show-in-lock-screen = false;
        };
        "org/gnome/desktop/peripherals/touchpad" = {
            tap-to-click = true;
            two-finger-scrolling-enabled = true;
        };
    };
}