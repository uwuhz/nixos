{
  description = "NixOS configuration with Niri and Home Manager";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

    home-manager = {
      url = "git+https://gitee.com/mirrors/home-manager-nix.git?ref=master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    agenix.url = "github:ryantm/agenix";   
    agenix.inputs.nixpkgs.follows = "nixpkgs";    

    luciole.url = "github:noctalia-dev/luciole";
  };

  outputs = { nixpkgs, home-manager, noctalia, luciole, agenix, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        ./hardware-configuration.nix
        noctalia.nixosModules.default
        home-manager.nixosModules.home-manager
        agenix.nixosModules.default

        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.user = import ./home.nix;
            sharedModules = [
              noctalia.homeModules.default
              luciole.homeModules.default
              agenix.homeManagerModules.default
            ];
          };
        }
      ];
    };
  };
}
