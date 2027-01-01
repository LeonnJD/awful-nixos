{
	description = "hello nix os flake please dont kill me thank u";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
		nixpkgs-git.url = "github:nixos/nixpkgs/master";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
		bedrock-on-linux = {
			url = "github:Wyze3306/BedrockOnLinux";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		musnix.url = "github:musnix/musnix";
		vice.url = "github:splitshotz/Vice";
		vicinae-extensions = {
			url = "github:vicinaehq/extensions";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nixgl.url = "github:nix-community/nixGL";
	};

	outputs = inputs@{
		self,
		nixpkgs,
		nixpkgs-stable,
		nixpkgs-git,
		home-manager,
		nix-flatpak,
		bedrock-on-linux,
		musnix,
		vice,
		vicinae-extensions,
		nixgl,
		...
	}: {
		nixosConfigurations = {
		
			starlight = nixpkgs.lib.nixosSystem {

				specialArgs = let system = "x86_64-linux"; in {
					inherit inputs system;
					overlays = [ nixgl.overlay ];

					pkgs-stable = import nixpkgs-stable {
						inherit system;
						overlays = [ nixgl.overlay ];
						config.allowUnfree = true;
					};

					pkgs-git = import nixpkgs-git {
						inherit system;
						overlays = [ nixgl.overlay ];
						config.allowUnfree = true;
					};
				};
				
				modules = [
					./configuration.nix
					nix-flatpak.nixosModules.nix-flatpak
					inputs.musnix.nixosModules.musnix
					vice.nixosModules.default { services.vice.enable = true; }

					({ pkgs, ... }: {
						environment.systemPackages = [
							bedrock-on-linux.packages.x86_64-linux.default
						];
					})
				];			
			};
		};
	};
}
