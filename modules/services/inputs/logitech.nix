{
  flake.modules.nixos.logitech = {
    # Allow device control from non-root users
    hardware.logitech.wireless.enable = true;
    
    programs.solaar = {
      enable = true;
      userService.enable = true;  # To run solaar on the background
    };
  };
}