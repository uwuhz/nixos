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
    # 使用代理加速拉取 nixpkgs 和 home-manager
    nixpkgs.url = "https://gh-proxy.com/https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";

    home-manager = {
      url = "https://gh-proxy.com/https://github.com/nix-community/home-manager/archive/master.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # 启用 Noctalia，因为你在 configuration.nix 中使用了它的 greeter
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = { inherit inputs; };  # 让所有模块都能访问 inputs

      modules = [
        ./configuration.nix
        ./hardware-configuration.nix

        # 引入 Noctalia 的 NixOS 模块，让 services.displayManager.noctalia-greeter 生效
        inputs.noctalia.nixosModules.default

        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.user = import ./home.nix;

            # 引入 Noctalia 的 Home Manager 模块（用于在 home.nix 中配置相关设置）
            sharedModules = [ inputs.noctalia.homeModules.default ];
          };
        }
      ];
    };
  };
}
