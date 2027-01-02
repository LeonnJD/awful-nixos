{ inputs, config, pkgs, pkgs-stable, pkgs-git, lib, ... }:

{
	imports = [ # Include the results of the hardware scan.
		./hardware-configuration.nix
		inputs.home-manager.nixosModules.home-manager
		inputs.musnix.nixosModules.musnix
	];

	musnix = {
		enable = true;
	};

	security = {
		rtkit.enable = true;
		polkit.enable = true;
	};

	boot = {
		loader = {
			efi.canTouchEfiVariables = true;
			
			systemd-boot.enable = false;

			grub = {
				enable = false;
				devices = ["nodev"];
				efiSupport = true;
				useOSProber = true;
			};
			
			limine = {
				enable = true;
				secureBoot.enable = true;
				extraConfig = "timeout: 5";
				extraEntries = ''
					  /Windows
					    protocol: efi
					    path: uuid(967c52cb-1313-488f-a91b-7d3afca2e4a9):/EFI/Microsoft/Boot/bootmgfw.efi
					'';
			};
		};

		kernelPackages = pkgs.linuxPackages_latest;
		kernelModules = [ "ntsync" ];
	};
	
	networking = {
		hostName = "starlight"; # Define your hostname.
		networkmanager.enable = true;
		firewall.enable = false;
	};

	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	hardware = {
		graphics = {
			enable = true;
			extraPackages = with pkgs; [
				mesa.opencl # Enables Rusticl (OpenCL) support
			];
		};


		bluetooth = {
			enable = true;
			powerOnBoot = false;
		};

		amdgpu.opencl.enable = true;
		i2c.enable = true;
		uinput.enable = true;
	};
	
	time = {
		timeZone = "America/Argentina/Buenos_Aires";
		hardwareClockInLocalTime = true;
	};

	i18n = {
		defaultLocale = "en_US.UTF-8";
		
		extraLocaleSettings = {
			LC_ADDRESS = "es_AR.UTF-8";
			LC_IDENTIFICATION = "es_AR.UTF-8";
			LC_MEASUREMENT = "es_AR.UTF-8";
			LC_MONETARY = "es_AR.UTF-8";
			LC_NAME = "es_AR.UTF-8";
			LC_NUMERIC = "es_AR.UTF-8";
			LC_PAPER = "es_AR.UTF-8";
			LC_TELEPHONE = "es_AR.UTF-8";
			LC_TIME = "es_AR.UTF-8";
		};
	};
	
	services = {
		displayManager = {
			sddm.enable = true;
			sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
		};
		
		desktopManager.plasma6.enable = true;
		
		blueman.enable = true;
		
		gvfs.enable = true;

		printing.enable = true;

		pulseaudio.enable = false;
		pipewire = {
			enable = true;
			alsa.enable = true;
			alsa.support32Bit = true;
			pulse.enable = true;
			wireplumber.enable = true;
		};

		flatpak = {
			enable = true;
			update.onActivation = true;
			remotes = lib.mkOptionDefault [
				{
					name = "flathub";
					location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
				}
			];
		};

		bootvine.enable = true;

		ollama = {
			enable = true;
			package = pkgs.ollama-rocm;
		};

		input-remapper.enable = true;

		gnome.gnome-keyring.enable = true;
	};

	virtualisation = {
		docker.enable = true;
	};

	nix = {
		gc = {
			automatic = true;
			dates = "daily";
			options = "--deleted-older-than 7d";
		};

		settings.auto-optimise-store = true;
	};

	nixpkgs.config.allowUnfree = true;

	users.users."leonjd" = {
		isNormalUser = true;
		description = "LeonJD";
		extraGroups = [ "networkmanager" "wheel" "audio" "input" "i2c" "docker"];
	};

	home-manager = {
		extraSpecialArgs = { inherit inputs; };
		users = {
			leonjd = import ./home.nix;
		};
	};	

	systemd = {
		packages = with pkgs; [
			lact
		];

		services.lactd.wantedBy = ["multi-user.target"];

		user.services.polkit-gnome-authentication-agent-1 = {
			description = "polkit-gnome-authentication-agent-1";
			wantedBy = [ "graphical-session.target" ];
			wants = [ "graphical-session.target" ];
			after = [ "graphical-session.target" ];
			serviceConfig = {
				Type = "simple";
				ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
				Restart = "on-failure";
				RestartSec = 1;
				TimeoutStopSec = 10;
			};
		};

	};
	
	programs = {
		nix-ld.enable = true;

		hyprland = {
			enable = true;
			xwayland.enable = true;
			withUWSM = true;
		};

		steam = {
			enable = true;	
			extest.enable = true;
			gamescopeSession.enable = true;
		};

		gamescope = {
			enable = true;
			capSysNice = true;
		};
		
		gamemode.enable = true;

		appimage = {
			enable = true;
			binfmt = true;
			package = pkgs.appimage-run.override {
				extraPkgs = pkgs: 
				[
					pkgs.icu
					pkgs.libxcrypt-legacy
					pkgs.python3
					pkgs.python3Packages.torch
					pkgs.cacert
					pkgs.openssl
					pkgs.gnutls
					pkgs.libsecret
					pkgs.systemd
				];
			};
		};

		git = {
			enable = true;
			package = pkgs.gitFull;
			config = {
				credential.helper = "libsecret";
			};
		};
	};

	environment = {
		systemPackages = (
			with pkgs; [ # rolling release programs here
				#Nix Necessary
				appimage-run			
				home-manager
				
				#Terminal
				kitty
				micro
				wget
				btop
				wev
				nvtop
				unzip
				sbctl
				
				#Utils
				fastfetch
				pulseaudio
				alsa-utils
				ffmpeg
				pavucontrol
				speedtest-cli
				stress

				#Wayland
				wl-clipboard
				grimblast
				swayosd
				wlogout
				polkit_gnome
				
				#Core Apps
				impression
				losslesscut
				vlc
				baobab
				lact
				evince
				libreoffice
				parabolic
				localsend
				
				#User Apps
				vesktop
				beeper
				discord
				ungoogled-chromium
				obs-studio
				feishin
				activate-linux
				vacuum-tube
				
				bitwig-studio
				krita
				
				jdk25
				nodejs
				qbittorrent
				(python3.withPackages (python-pkgs: with python-pkgs; [
					ollama
					discordpy
					requests
					beautifulsoup4
					#chromadb
					playwright
					httpx-curl-cffi
				]))
				playwright-driver.browsers

				godot
				love

				vinegar
				(prismlauncher.override {
					jdks = [
						temurin-bin-21
						temurin-bin-25
					];
				})
				ryubing

				wineWow64Packages.yabridge
				#wineWow64Packages.stable
				yabridge
				yabridgectl
				#decent-sampler

				kdePackages.plasma-bigscreen
				kdePackages.kdeconnect-kde
				kdePackages.plasma-keyboard
				kdePackages.kdialog

			]) ++ (with pkgs-stable; [
				# stable programs here
				gearlever
				vital
				handbrake
			]) ++ (with pkgs-git; [
				# latest version, must be compiled
				discord-phoenix
			]
		);

		sessionVariables = {
			PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
			PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
			SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";
			NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";
		};
		

		variables = {
			RUSTICL_ENABLE = "radeonsi";
		};

		plasma6.excludePackages = with pkgs.kdePackages; [
			aurorae
			plasma-browser-integration
			plasma-workspace-wallpapers
			konsole
			elisa
			okular
			kate
			ktexteditor
			khelpcenter
			krdp
			discover
		];
	};

	services.flatpak.packages = [
		"com.github.tchx84.Flatseal"
		"io.github.giantpinkrobots.flatsweep"
		
		"org.vinegarhq.Sober"
		#"com.bitwig.BitwigStudio"
	];

	fonts.packages = with pkgs; [
		noto-fonts
		noto-fonts-cjk-sans
		noto-fonts-color-emoji
		liberation_ttf
		fira-code
		fira-code-symbols
		mplus-outline-fonts.githubRelease
		dina-font
		proggyfonts
		font-awesome
	]; 
	#++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

	nixpkgs.overlays = [(final: prev: {
		# For the standalone
		vital = prev.vital.overrideAttrs (old: {
		  postFixup = (old.postFixup or "") + ''
		    wrapProgram $out/bin/Vital \
		      --prefix LD_LIBRARY_PATH : "/nix/store/zm9vsqqz6y4ss2kws9j6caj52wav2v49-mesa-25.0.5/lib:/nix/store/32z9wfjbi4ybp3g9vblafgz92731bqp3-mesa-25.0.5/lib:/nix/store/kxfp8jh8xyd8f24hr0l21ssbikwn0qan-mesa_glxindirect/lib:/nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib"
		  '';
		});
		# For running in a DAW (in this example, Bitwig)
		bitwig-studio = prev.bitwig-studio.overrideAttrs (old: {
		  postFixup = (old.postFixup or "") + ''
		    wrapProgram $out/bin/bitwig-studio \
		      --prefix LD_LIBRARY_PATH : "/nix/store/zm9vsqqz6y4ss2kws9j6caj52wav2v49-mesa-25.0.5/lib:/nix/store/32z9wfjbi4ybp3g9vblafgz92731bqp3-mesa-25.0.5/lib:/nix/store/kxfp8jh8xyd8f24hr0l21ssbikwn0qan-mesa_glxindirect/lib:/nix/store/sq50878z0rdxwdyjw3fvbgf6wkpcnpcp-libglvnd-1.7.0/lib"
		  '';
		});

		vice-clipper = prev.vice-clipper.overridePythonAttrs (old: {
			dontCheckPythonMetadata = true;
		});
	})];
	
	system.stateVersion = "26.05";
}
