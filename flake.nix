{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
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
    nixosConfigurations.ButzenTV = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs;};
      modules = [
        ./hardware/ButzenTV
        ./modules
        {
          networking.hostName = "ButzenTV";
          networking.hostId = "137fa411";
        }
      ];
    };
  };
}
