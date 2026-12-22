{
  description = "NixOS configuration with Niri and Home Manager";

  inputs = {
    # 通过代理获取 nixpkgs 与 Home Manager
    nixpkgs.url = "git+https://mirrors.nju.edu.cn/git/nixpkgs.git?ref=nixos-unstable&shallow=1";

    home-manager = {
      url = "git+https://gitee.com/mirrors/home-manager-nix.git?ref=master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, noctalia, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./configuration.nix
        ./hardware-configuration.nix
        noctalia.nixosModules.default
        home-manager.nixosModules.home-manager

        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.user = import ./home.nix;
            sharedModules = [ noctalia.homeModules.default ];
          };
        }
      ];
    };
  };
}
