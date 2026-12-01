{ pkgs, lib, config, ... }:

{
	config = {
		# Enable common container config files in /etc/containers
		boot.binfmt = {
			emulatedSystems = [ "aarch64-linux" ];
			preferStaticEmulators = true; # required to work with podman
		};
		virtualisation = {
      containers.enable = true;
      docker.enable = true;
			# podman = {
			# 	enable = true;
			# 	# Create a `docker` alias for podman, to use it as a drop-in replacement
			# 	dockerCompat = true;
			# 	# Required for containers under podman-compose to be able to talk to each other.
			# 	defaultNetwork.settings.dns_enabled = true;
			# };
		};

		home-manager.users.oxters168 = ./home.nix;
		home-manager.backupFileExtension = "backup";
		users.extraGroups.docker.members = [ "oxters168" ];
		users.users.oxters168 = {
			isNormalUser = true;
			description = "Oxters";
			hashedPassword = "$6$0bdc5bFsjzAQc1oP$KpVQeyda.tLkT3Cfxr0AByXxEcIrzlJfpfDM4qtKpP9xx2x2OwyCAmrmO/lgws/yDNecOms03ImtJ7AUpcJHb.";
			extraGroups = [ "networkmanager" "wheel" "docker" ];#"podman" ];
			packages = with pkgs; [
				qemu
				virtiofsd
				keepassxc
				firefox
				telegram-desktop
				godot_4_6
				inkscape-with-extensions
				onedrive
				android-tools
				android-studio
				jdk11
				steam-run
				ungoogled-chromium
				insomnia
				sayonara
				gimp3
				thunderbird
				nicotine-plus
				blender
				discord
				aseprite
				obs-studio
				tailscale
				nomachine-client
				syncthing
				obsidian
				signal-desktop
				mailspring
				typst
				steam
				unityhub
				vlc
				jetbrains.idea
				vdhcoapp
				scrcpy
				lame
				lazygit
        nextcloud-client
        localsend
        calibre
        koodo-reader
				# virtualbox
			];
		};
		environment.sessionVariables = {
			ANDROID_HOME = "$HOME/Android/Sdk";
			JAVA_HOME = pkgs.jdk11.home;
		};

		# services.onedrive.enable = true;

		# mounts a FUSE filesystem on /bin that makes things available in $PATH
		# https://github.com/mic92/envfs
		services.envfs.enable = true;

    programs.droidcam.enable = true;

		services.tailscale.enable = true;

    # add CUPS Linux drivers for Canon printers
    # services.printing.enable = true;
    # services.printing.drivers = [ pkgs.cnijfilter2 ];
    services.printing = {
      enable = true;
      drivers = [
        (pkgs.cnijfilter2.overrideAttrs (old: {
          version = "6.90";
          src = pkgs.fetchzip {
            # direct link from Canon's download button, or a copy you host yourself
            url = "https://gdlp01.c-wss.com/gds/9/0100012819/01/cnijfilter2-source-6.90-1.tar.gz";
            hash = "sha256-kvMEC2IR448JAM8unoLzF01GDlWhTSk/gi6giHI0u0E=";
          };
        }))
      ];
    };
    hardware.printers = {
      ensurePrinters = [
        {
          name = "Canon-TS4320";
          location = "Home";
          deviceUri = "usb://Canon/TS4300%20series?serial=603011&interface=1";
          model = "canonts4300.ppd";
          ppdOptions = {
            PageSize = "A4";
          };
        }
      ];
    };

    # Francesco's ZeroTier
    # services.zerotierone = {
    #   enable = true;
    #   joinNetworks = [
    #     "2873fd00f23a15f4"
    #   ];
    # };
    # Mattia's ZeroTier
    services.zerotierone = {
      enable = true;
      joinNetworks = [
        "ebe7fbd445e410de"
      ];
    };

    # services.caddy = {
    #   enable = true;
    #   virtualHosts."oxtower.hartley-komodo.ts.net".extraConfig = ''
    #     reverse_proxy 127.0.0.1:8443
    #   '';
    # };
    # Allow the Caddy user(and service) to edit certs
    # services.tailscale.permitCertUid = "caddy";

    # users.users.nextcloud.extraGroups = ["users"];
    environment.etc."nextcloud-admin-pass".text = "toor";
    services.nextcloud = {
      enable = true;
      package = pkgs.nextcloud32;
      hostName = "oxtower.hartley-komodo.ts.net";
      https = true;
      # database.createLocally = true;
      configureRedis = true;
      autoUpdateApps.enable = true;
      enableImagemagick = true;
      config = {
        adminuser = "oxters168";
        adminpassFile = "/etc/nextcloud-admin-pass"; # TODO: change to SOP or something similar
        # dbtype = "pgsql"; # tried a lot to get this to work but failed
        dbtype = "sqlite";
      };
      extraAppsEnable = true;
      extraApps = with config.services.nextcloud.package.packages.apps; {
        inherit previewgenerator news contacts calendar tasks onlyoffice notes deck;
      };
      settings = {
        defaultPhoneRegion = "US";
        overwriteprotocol = "https";
        trusted_domains = [ "localhost" "127.0.0.1" "oxtower" "oxtower.hartley-komodo.ts.net"];
        enabledPreviewProviders = [
          "OC\\Preview\\BMP"
          "OC\\Preview\\GIF"
          "OC\\Preview\\JPEG"
          "OC\\Preview\\Krita"
          "OC\\Preview\\MarkDown"
          "OC\\Preview\\MP3"
          "OC\\Preview\\OpenDocument"
          "OC\\Preview\\PNG"
          "OC\\Preview\\TXT"
          "OC\\Preview\\XBitmap"
          # Not included by default
          "OC\\Preview\\HEIC"
          "OC\\Preview\\Movie"
          "OC\\Preview\\MP4"
        ];
      };
    };
    services.nginx.virtualHosts.${config.services.nextcloud.hostName} = {
      forceSSL = true;
      # enableACME = true;
      sslCertificate = "/var/lib/tailscale/certs/oxtower.hartley-komodo.ts.net.crt";
      sslCertificateKey = "/var/lib/tailscale/certs/oxtower.hartley-komodo.ts.net.key";
    };
    # services.nginx.virtualHosts = lib.map (domain: {
    #   ${domain} = {
    #     forceSSL = true;
    #     # enableACME = true;
    #     sslCertificate = "/var/lib/tailscale/certs/${config.services.nextcloud.hostName}.crt";
    #     sslCertificateKey = "/var/lib/tailscale/certs/${config.services.nextcloud.hostName}.key";
    #   };
    # }) config.services.nextcloud.settings.trusted_domains;
    systemd.services.get-tailscale-certs = {
      description = "Automatic certificate renewal with Tailscale";

      script = ''
        ${pkgs.tailscale}/bin/tailscale cert ${config.services.nextcloud.hostName}
        chown nginx:nginx /var/lib/tailscale/
        chown nginx:nginx /var/lib/tailscale/certs/
        chown nginx:nginx /var/lib/tailscale/certs/${config.services.nextcloud.hostName}.{key,crt}
        systemctl --no-block try-reload-or-restart nginx.service
      '';

      after = [ "network-online.target" "tailscaled.service" "nginx.service" ];
      wants = [ "network-online.target" "tailscaled.service" "nginx.service" ];

      # Runs once a month
      startAt = [ "*-*-01" ];

      serviceConfig = {
        WorkingDirectory = "/var/lib/tailscale/certs";
      };
    };
    # users.users.nginx.extraGroups = [ "wheel" ];
    # systemd.services.nginx = {
    #   requires = [ "var-lib-tailscale-certs.mount" ];
    # };
    # security.acme = {
    #   acceptTerms = true;
    #   certs = {
    #     ${config.services.nextcloud.hostName}.email = "contact@oxgames.co";
    #   };
    # };
    # services.postgresql = {
    #   enable = true;
    #   ensureDatabases = [ "nextcloud" ];
    #   ensureUsers = [
    #     {
    #       name = "nextcloud";
    #       ensureDBOwnership = true;
    #       # ensurePermissions."DATABASE nextcloud" = "ALL PRIVILEGES";
    #     }
    #   ];
    # };
    # # ensure that postgres is running *before* running the setup
    # systemd.services."nextcloud-setup" = {
    #   requires = ["postgresql.service" "var-lib-nextcloud.mount" ];
    #   after = ["postgresql.service"];
    #   # serviceConfig.RequiresMountsFor = [ "/var/lib/nextcloud" ];
    # };
    # systemd.services."nextcloud-update-db" = {
    #   # requires = ["nextcloud-setup"];
    #   after = ["nextcloud-setup.service"];
    # };
    # systemd.services."nextcloud-cron" = {
    #   # requires = ["nextcloud-setup" "nextcloud-update-db"];
    #   requires = [ "var-lib-nextcloud.mount" ];
    #   after = ["nextcloud-setup.service" "nextcloud-update-db.service"];
    # };

		services.sunshine = {
			enable = true;
			autoStart = true;
			capSysAdmin = true;
			openFirewall = true;
		};
	};
}
