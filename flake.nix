{
  inputs = {
    nixpkgs.url = "git+https://mirrors.tuna.tsinghua.edu.cn/git/nixpkgs.git?ref=nixos-unstable&shallow=1";

    home-manager = {
      url = "git+https://gitee.com/mirrors/home-manager-nix.git?ref=master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    nix-secrets = { 
      url = "github:unnamed-systems/nix-secrets";
      inputs.nixpkgs.follows = "nixpkgs";
    };       

    luciole.url = "github:noctalia-dev/luciole";

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    deepseek-harness = {
      url = "github:moraxyc/deepseek-harness.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
   
    clash-verge.url = "github:zhouzhinian/clash-verge-nix";
  };
  
  outputs = { nixpkgs, ... }@inputs:
    let
      system = "x86_64-linux";
    in  
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          ./hardware-configuration.nix
          inputs.noctalia.nixosModules.default
          inputs.home-manager.nixosModules.home-manager
          inputs.nix-secrets.nixosModules.default
          inputs.clash-verge.nixosModules.default
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.sharedModules = [
              inputs.noctalia.homeModules.default
              inputs.luciole.homeModules.default
            ];
            home-manager.users.user = import ./home.nix;
          }
        ];
      };
    };
}
