{
  inputs = {nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";};

  outputs = {
    self,
    nixpkgs,
  }: {
    nixosConfigurations.kiosk = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hardware
        ./modules
      ];
    };
  };
}
