{
  flake.modules.nixos.logitech = {
    programs.solaar = {
      enable = true;
      userService.enable = true;  # To run solaar on the background
    };
  };
}