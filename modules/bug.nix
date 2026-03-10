{ denTest, ... }:
{
  flake.tests.bogus = {

    test-hm-user = denTest (
      {
        den,
        lib,
        igloo, # igloo = nixosConfigurations.igloo.config
        tuxHm, # tuxHm = igloo.home-manager.users.tux
        ...
      }:
      {
        den.hosts.x86_64-linux.igloo.users.tux.classes = [ "homeManager" ];

        den.ctx.hm-user = {
          includes = [
            {
              homeManager = {
                programs.nix-index.enable = true;
              };
            }
          ];
        };

        expr = tuxHm.programs.nix-index.enable;
        expected = true;
      }
    );

    test-user = denTest (
      {
        den,
        lib,
        igloo, # igloo = nixosConfigurations.igloo.config
        tuxHm, # tuxHm = igloo.home-manager.users.tux
        ...
      }:
      {
        den.hosts.x86_64-linux.igloo.users.tux.classes = [ "homeManager" ];

        den.ctx.user = {
          includes = [
            {
              homeManager = {
                programs.nix-index.enable = true;
              };
            }
          ];
        };

        expr = tuxHm.programs.nix-index.enable;
        expected = true;
      }
    );

    test-hm-host = denTest (
      {
        den,
        lib,
        igloo, # igloo = nixosConfigurations.igloo.config
        tuxHm, # tuxHm = igloo.home-manager.users.tux
        ...
      }:
      {
        den.hosts.x86_64-linux.igloo.users.tux.classes = [ "homeManager" ];

        den.ctx.hm-host = {
          includes = [
            {
              nixos = {
                home-manager.useGlobalPkgs = true;
              };
            }
          ];
        };

        expr = igloo.home-manager.useGlobalPkgs;
        expected = true;
      }
    );

  };
}
