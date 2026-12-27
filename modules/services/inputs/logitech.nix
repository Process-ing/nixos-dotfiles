{
  flake.modules.nixos.logitech = {
    hardware.logitech.wireless.enable = true;
    programs.solaar = {
      enable = true;
      userService.enable = true;  # To run solaar on the background
    };

    # See issue https://github.com/NixOS/nixpkgs/issues/607147
    nixpkgs.overlays = [
      (final: prev: {
        pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
          (pyFinal: pyPrev: {
            hid-parser = pyPrev.hid-parser.overridePythonAttrs (old: {
              build-system = [ pyFinal.flit-core_3 ];
            });
          })
        ];
      })
    ];
  };
}