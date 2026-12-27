{
  flake.modules.homeManager.devenv = { pkgs, ... }: let
    devenv = pkgs.devenv.override {
      # https://github.com/NixOS/nixpkgs/issues/606560
      nixVersions = pkgs.nixVersions // {
        nixComponents_git = pkgs.nixVersions.nixComponents_git.overrideScope (
          finalScope: prevScope: { libgit2 = pkgs.libgit2; }
        );
      };
    };
  in {
    home.packages = [ devenv ];
  };
}