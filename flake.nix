{
 inputs = {
   nixpkgs.url = "https://gh-proxy.com/https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
   home-manager.url = "https://gh-proxy.com/https://github.com/nix-community/home-manager/archive/master.tar.gz";
   home-manager.inputs.nixpkgs.follows = "nixpkgs";
 };

 outputs = { nixpkgs, home-manager, ... }: {
   nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
     ./configuration.nix
     home-manager.nixosModules.home-manager
     {
      home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.user = import ./home.nix;
     };
    } 
   ];
  };
 };
}        
