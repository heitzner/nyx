{ config, ... }:

{

  nix = {
      daemonCPUSchedPolicy = "idle";
      daemonIOSchedClass = "idle";
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  settings = {
      auto-optimise-store = false;
    };
  };
  nixpkgs.config.allowUnfree = true;
  system.copySystemConfiguration = true;

}
