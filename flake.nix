{
  description = "NixOS configuration with Niri and Home Manager";

  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  inputs = {
    nixpkgs.url = "https://gh-proxy.com/https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";

    home-manager = {
      url = "https://gh-proxy.com/https://github.com/nix-community/home-manager/archive/master.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # 可选：如果你要使用 Noctalia 的 Home Manager 模块或 Cachix 缓存
    # noctalia = {
    #   url = "github:noctalia-dev/noctalia";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = { inherit inputs; };  # 推荐：让模块能访问 inputs

      modules = [
        ./configuration.nix
        ./hardware-configuration.nix   # 显式列出，更清晰

        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.user = import ./home.nix;

            # 如果启用了 noctalia input，并想使用它的 HM 模块：
            # sharedModules = [ inputs.noctalia.homeModules.default ];
          };
        }
      ];
    };
  };
}
