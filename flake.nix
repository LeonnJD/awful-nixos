{
	description = "hello nix os flake please dont kill me thank u";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable/";
		nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
		bedrock-on-linux = {
			url = "github:Wyze3306/BedrockOnLinux/3.0.0";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		musnix.url = "github:musnix/musnix";
		vice.url = "github:splitshotz/Vice";
		vicinae-extensions = {
			url = "github:vicinaehq/extensions";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		cachyos.url = "github:xddxdd/nix-cachyos-kernel";
		#nixpkgs.follows = "cachyos/nixpkgs";
		#eacnix.url = "github:samos667/eacnix";
	};

	outputs = inputs@{
		self,
		nixpkgs,
		nixpkgs-stable,
		home-manager,
		nix-flatpak,
		bedrock-on-linux,
		musnix,
		vice,
		vicinae-extensions,
		#eacnix,
		cachyos,
		...
	}: {
		nixosConfigurations = {

			extra-substituters = [ "https://cache.forall.systems" ];
			extra-trusted-public-keys = [
				"cache.forall.systems:5PmD7QO4MSF8YgyRZtkSGXRDo96H3bybIf2SsQh8ScI="
			];

		
			starlight = nixpkgs.lib.nixosSystem {

				specialArgs = let system = "x86_64-linux"; in {
					inherit inputs system;

					pkgs-stable = import nixpkgs-stable {
						inherit system;
						config.allowUnfree = true;
					};
				};
				
				modules = [
					./configuration.nix
					nix-flatpak.nixosModules.nix-flatpak
					inputs.musnix.nixosModules.musnix
					vice.nixosModules.default { services.vice.enable = true; }
					#eacnix.nixosModules.default
					cachyos.nixosModules.cachyos-eac
					cachyos.nixosModules.epic-eac
					

					({ pkgs, ... }: {
						environment.systemPackages = [
							bedrock-on-linux.packages.x86_64-linux.default
						];

						nixpkgs.overlays = [ cachyos.overlays.pinned ];

						#eacnix.enable = true;
						## Optional: boot Bazzite's kernel instead of Fedora's.
						#eacnix.vendor = "bazzite";
						## Optional: list "NixOS EAC" in the firmware's boot menu.
						#eacnix.boot.addToBootOrder = true;
					})
				];			
			};
		};
	};
}
