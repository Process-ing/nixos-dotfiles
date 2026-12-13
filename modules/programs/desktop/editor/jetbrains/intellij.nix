{ inputs, ... }:

{
  flake.modules.homeManager.intellij =
    { lib, pkgs, ... }:
    let
      intellij = pkgs.intellij-idea;

      plugins = inputs.nix-jetbrains-plugins.lib.pluginsForIde pkgs intellij [
        "com.github.catppuccin.jetbrains"
        "com.github.catppuccin.jetbrains_icons"
        "com.github.copilot"
        "org.jetbrains.fortran"
      ];
    in
    {
      home.packages = [
        (pkgs.jetbrains.plugins.addPlugins intellij (lib.attrValues plugins))
      ];
    };
}
