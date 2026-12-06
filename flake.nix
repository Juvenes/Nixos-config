{
    description = "A Nix centralized for Personnal use";

    inputs = {
        # NixPkgs
        nixpkgs.url = "nixpkgs/nixos-26.11";
        nixpkgs-unstable.url = "nixpkgs/nixos-unstable";

        # Home manager
        home-manager.url = "github:nix-community/home-manager/release-26.11";
        home-manager.inputs.nixpkgs.follows = "nixpkgs";

	    # NixVim
	    nixvim.url = "github:nix-community/nixvim/nixos-26.11";

        stylix.url = "github:nix-community/stylix/release-26.11";
        stylix.inputs.nixpkgs.follows = "nixpkgs";
    };

    outputs = inputs@{ nixpkgs, ... }: 
        let
            settings = import ./settings.nix;
        in {
            nixosConfigurations.${settings.hostname} = nixpkgs.lib.nixosSystem {
                system = settings.system;
                specialArgs = { inherit inputs; inherit settings; };
                modules = [ inputs.stylix.nixosModules.stylix ./configurations/nixos.nix ./configurations ];
            };
        };
}
