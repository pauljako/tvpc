{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    dial-reference = {
      url = "github:pauljako/dial-reference";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    dial-reference,
  }: {
    nixosConfigurations.Kiosk = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs;};
      modules = [
        ./hardware
        ./modules
      ];
    };
  };
}
