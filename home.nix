{ config, pkgs, inputs, ... }:

{
	home.username = "leonjd";
	home.homeDirectory = "/home/leonjd";

	home.stateVersion = "26.05";

	home.packages = [];
	
	home.sessionVariables = {
		EDITOR = "micro";
	};
	
	programs.home-manager.enable = true;

	home.file = {
		hyprlandConfig = {
			enable = true;
			force = true;
			
			source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos/hyprland.lua";
			target = ".config/hypr/hyprland.lua";
		};

		kittyConfig = {
			enable = true;
			force = true;

			text = "confirm_os_window_close 0";
			target = ".config/kitty/kitty.conf";
		};

		mangoConfig = {
			enable = false;
			force = true;

			source = config.lib.file.mkOutOfStoreSymlink "/etc/nixos/mango.conf";
			target = ".config/mango/config.conf";
		};

		godotExportTemplates = {
			enable = true;
			force = true;

			source = "${pkgs.godot_4-export-templates-bin}/share/godot/export_templates";
			target = ".local/share/godot/export_templates";
		};
		
		
	};

	xdg = {
		mime.enable = true;
		
		mimeApps = {
			enable = true;
			defaultApplications = {
				"inode/directory" = "org.kde.dolphin.desktop";
				"audio/x-vorbis+ogg" = "vlc.desktop";
				"audio/mpeg" = "vlc.desktop";
				"audio/flac" = "vlc.desktop";
				"video/mp4" = "vlc.desktop";
				"x-scheme-handler/beeper" = "beepertexts.desktop";
				"x-scheme-handler/discord" = "vesktop.desktop";
				"x-scheme-handler/discord-477926053420072961" = "discord-477926053420072961.desktop";
				"application/zip" = "org.kde.ark.desktop";
				"application/pdf" = "org.gnome.Evince.desktop";
				"application/x-pdf" = "org.gnome.Evince.desktop";
				"application/vnd.openxmlformats-officedocument.wordprocessingml.document" = "writer.desktop";
				"default-web-browser" = "firefox.desktop";
			};
			
			associations.added = {
				"audio/x-vorbis+ogg" = "vlc.desktop";
				"audio/mpeg" = "vlc.desktop";
				"video/mp4" = "vlc.desktop";
			};
		};
	};
	
	programs.vicinae = {
		enable = true;
		
		settings = {

			global_shortcuts.toggle = "";
			
			theme = {
				dark = {
					name = "libadwaita-light";
					icon_theme = "default";
				};
				
				light = {
					name = "libadwaita-light";
					icon_theme = "default";
				};
			};
			
			launcher_window = {
				rounding = 0;
				opacity = 1;
				
				client_side_decorations = {
					border_width = 0;
					shadow_size = 0;
				};
			   
				compact_mode.enabled = true;
				
				material = "none";
			};
			
			providers = {
				ai.enabled = false;
				browser-extension.enabled = false;
				dictation.enabled = false;
				wm.enabled = false;
				
				snippets.preferences = {
					enabled = true;
					undo = true;
					layout = "";
					prePasteDelay = 0;
					keyDelay = 2;
				};
			};
		};
		
		extensions = with inputs.vicinae-extensions.packages.${pkgs.stdenv.hostPlatform.system}; [
			#bluetooth
			flathub-search
			pulseaudio
			wifi-commander
			nix
		];
		
	};

	programs.firefox = {
		enable = true;
		
		policies = {
			DisplayBookmarksToolbar = false;
			
	    	DisableFirefoxStudies = true;
	    	DontCheckDefaultBrowser = true;
	    	
	    	UserMessaging = {
	    		ExtensionRecommendations = false;
	    		UrlbarInterventions = false;
	    		SkipOnboarding = true;
	    		MoreFromMozilla = false;
	    		FirefoxLabs = true;
	    	};
	    	
	    	FirefoxSuggest = {
	    		WebSuggestions = false;
	    		SponsoredSuggestions = false;
	    		ImproveSuggest = false;
	    		Locked = true;
	    	};
	    	
	    	AutofillAddressEnabled = false;
	    	AutofillCreditCardEnabled = false;
	    	SSLVersionMin = "tls1.2";
	    	PostQuantumKeyAgreementEnabled = true;
	    	HttpAllowlist = [
	    		"http://localhost"
	    		"http://127.0.0.1"
	    	];
	    	
	    	DisableTelemetry = true;
	    	EnableTrackingProtection = {
	    		Value = false;
	    		Locked = false;
	    		Cryptomining = false;
	    		Fingerprinting = false;
	    		Exceptions = [];
	    	};
	    	DisablePocket = true;
	    	NetworkPrediction = false;
	    	
	    	SanitizeOnShutdown = {
	    		Cache = false;
	    		FormData = false;
	    		SiteSettings = false;
	    		OfflineApps = false;
	    	};
	    	
			SearchEngines = {
				Remove = [
					"eBay"
					"Bing"
					"Ecosia"
					"Wikipedia"
					"Perplexity"
				];

				Add = [
					{
						"Name" = "DuckDuckGo";
						"URLTemplate" = "https://duckduckgo.com/?q={searchTerms}&ia=web&assist=false";
						"IconURL" = "https://duckduckgo.com/favicon.ico";
						"Alias" = "ddg";
						"Description" = "Duckduckgo without AI integrations";
					}
				];

				Default = "DuckDuckGo";
			};
			SearchSuggestEnabled = false;
		};
		
		profiles.leonjd = {
			isDefault = true;
			name = "LeonJD";
			settings = {
				"sidebar.verticalTabs" = true;
				"browser.uidensity" = 1;
				"browser.toolbars.bookmarks.visibility" = false;
				"sidebar.main.tools" = "opentabs";

				"browser.tabs.closeWindowWithLastTab" = false;
				"ui.key.menuAccessKeyFocuses" = false;

				"browser.startup.homepage" = "about:blank";
				"startup.homepage_welcome_url" = "about:blank";
			
				#### FEATURES ###
				"layout.spellcheckDefault" = 1;
				# Use the systems native filechooser portal
				"widget.use-xdg-desktop-portal.file-picker" = 1;
				# allow adblockers to act everywhere. WARNING this is a security hole.
				"extensions.webextensions.restrictedDomains" = "";
				"media.webrtc.camera.allow-pipewire" = true;
				"browser.download.always_ask_before_handling_new_types" = true;
				#### DEBLOAT ###
				"browser.discovery.enabled" = false;
				"app.shield.optoutstudies.enabled" = false;
				"browser.topsites.contile.enabled" = false;
				"browser.urlbar.suggest.quicksuggest.sponsored" = false;
				"browser.urlbar.trending.featureGate" = false;
				"browser.newtabpage.activity-stream.feeds.section.topstories" = false;
				"browser.newtabpage.activity-stream.feeds.snippets" = false;
				"browser.newtabpage.activity-stream.section.highlights.includePocket" = false;
				"browser.newtabpage.activity-stream.section.highlights.includeBookmarks" = false;
				"browser.newtabpage.activity-stream.section.highlights.includeDownloads" = false;
				"browser.newtabpage.activity-stream.section.highlights.includeVisited" = false;
				"browser.newtabpage.activity-stream.showSponsored" = false;
				"browser.newtabpage.activity-stream.system.showSponsored" = false;
				"browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
				# Privacy: Disable automatic opening in new windows (manually still works)
				# https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/9881
				"browser.link.open_newwindow" = 3;
				# Privacy: Set all window open modes to abide above method
				"browser.link.open_newwindow.restriction"= 0;
				#### PRIVACY ###
				"privacy.resistFingerprinting" = "true";
				# disable sending downloaded files to the internet
				"browser.safebrowsing.downloads.remote.enabled" = false;
				"network.dns.disablePrefetch" = false;
				# redundancy: disable network prefetching
				"network.predictor.enabled" = false;
				# disable preloading websites when hovering over links
				"network.http.speculative-parallel-limit" = 0;
				# disable connecting to bookmarks when hovering over them
				"browser.places.speculativeConnect.enabled" = "false";
				"privacy.globalprivacycontrol.enabled" = true;
				"privacy.clearOnShutdown_v2.cookiesAndStorage" = true;
				"privacy.fingerprintingProtection" = true;
				"browser.contentblocking.category" = "strict";
				"extensions.pocket.enabled" = false;
				"browser.search.suggest.enabled" = false;
				"browser.search.suggest.enabled.private" = false;
				"browser.urlbar.suggest.searches" = false;
				# store media in cache only on private browsing
				"browser.privatebrowsing.forceMediaMemoryCache" = true;
				"network.http.referer.XOriginTrimmingPolicy" = 2;
				# Privacy: Disable CSP reporting
				# https://bugzilla.mozilla.org/show_bug.cgi?id=1964249
				"security.csp.reporting.enabled" = false;
				#### SECURITY ###
				#"browser.formfill.enable" = false;
				"pdfjs.enableScripting" = false;
				#"signon.autofillForms" = false
				# UNCLEAR
				"signon.formlessCapture.enabled" = false;
				# prevent scripts from moving or resizing windows
				"dom.disable_window_move_resize" = true;
				# Security: Disable remote debugging feature
				# https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/16222
				"devtools.debugger.remote-enabled" = false;
				# Security: Restrict directories from which extensions can be loaded (Unclear)
				# https://archive.is/DYjAM
				"extensions.enabledScopes" = 5;
				#### SSL ###
				# Security: Require safe SSL negotiation to avoid potentially MITMed sites
				"security.ssl.require_safe_negotiation" = true;
				# Security: Disable TLS1.3 0-RTT as key encryption may not be forward secret
				# https://github.com/tlswg/tls13-spec/issues/1001
				"security.tls.enable_0rtt_data" = 2;
				# Security: Enable strict public key pinning, prevents some MITM attacks
				"security.cert_pinning.enforcement_level" = 2;
				# Security: Enable CRLite to ensure that revoked certificates are detected
				"security.pki.crlite_mode" = 2;
				# Security: Treat unsafe negotiation as broken
				# https://wiki.mozilla.org/Security:Renegotiation
				# https://bugzilla.mozilla.org/1353705
				"security.ssl.treat_unsafe_negotiation_as_broken" = true;
				#  Security: Display more information on Insecure Connection warning pages
				# Test: https://badssl.com
				"browser.xul.error_pages.expert_bad_cert" = true;
			};
		};
	};

	services.hyprpaper = {
		enable = true;
		settings = {
			splash = false;
			wallpaper = [{
				fit_mode = "fill";
				monitor = "";
				path = "/home/leonjd/Pictures/Wallpaper/AMTAO.jpg";
			}];
		};
	};

	programs.waybar = {
		enable = true;
		settings = [{
			output = "";
			layer = "top";
			modules-left = ["hyprland/workspaces"];
			modules-center = ["hyprland/window"];
			modules-right = ["tray" "clock"];
			"hyprland/window" = {
				max-length = 50;
			};
			clock = {
				"format-alt" = "{:%a, %d. %b  %H:%M}";
			};
			
			tray = {
				"icon-size" = 19;
				"spacing" = 4;
				"icons" = {
					"blueman" = false;
					"vicinae" = false;
				};
			};
			
		}];
	};
}
