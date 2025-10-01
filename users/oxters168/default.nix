{ pkgs, ... }:

{
	config = {
		# Enable common container config files in /etc/containers
		boot.binfmt = {
			emulatedSystems = [ "aarch64-linux" ];
			preferStaticEmulators = true; # required to work with podman
		};
		virtualisation.containers.enable = true;
		virtualisation = {
			podman = {
				enable = true;
				# Create a `docker` alias for podman, to use it as a drop-in replacement
				dockerCompat = true;
				# Required for containers under podman-compose to be able to talk to each other.
				defaultNetwork.settings.dns_enabled = true;
			};
		};

		home-manager.users.oxters168 = ./home.nix;
		home-manager.backupFileExtension = "backup";
		users.extraGroups.docker.members = [ "oxters168" ];
		users.users.oxters168 = {
			isNormalUser = true;
			description = "Oxters";
			hashedPassword = "$6$0bdc5bFsjzAQc1oP$KpVQeyda.tLkT3Cfxr0AByXxEcIrzlJfpfDM4qtKpP9xx2x2OwyCAmrmO/lgws/yDNecOms03ImtJ7AUpcJHb.";
			extraGroups = [ "networkmanager" "wheel" "docker" "podman" ];
			packages = with pkgs; [
				qemu
				virtiofsd
				keepassxc
				firefox
				telegram-desktop
				godot_4
				inkscape-with-extensions
				onedrive
				android-tools
				android-studio
				jdk11
				steam-run
				ungoogled-chromium
				insomnia
				sayonara
				gimp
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
				# virtualbox
			];
		};
		environment.sessionVariables = {
			ANDROID_HOME = "$HOME/Android/Sdk";
		};

		# does not seem to play well with the gnome extension
		# services.onedrive.enable = true;
		# systemd.user.services.onedrive.enable = true;

		# mounts a FUSE filesystem on /bin that makes things available in $PATH
		# https://github.com/mic92/envfs
		services.envfs.enable = true;

		services.tailscale.enable = true;

		services.sunshine = {
			enable = true;
			autoStart = true;
			capSysAdmin = true;
			openFirewall = true;
		};
	};
}
