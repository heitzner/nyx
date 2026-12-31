{ config, pkgs, ... }:

  # I set the env_var here instead so it's cohesive
  let
   myTextEditor = "vim";
  in
   
{
  # Set vim as default text editor
  environment.variables = {
    EDITOR = myTextEditor;
    VISUAL = myTextEditor;
    SUDO_EDITOR = myTextEditor;
  };

  # NetworkManager shenanigans
  systemd.network.wait-online.enable = false;

  # HDD-specific settings
  boot.kernelModules = [ "bfq" ];

  services.udev.extraRules = ''
  ACTION=="add|change", KERNEL=="sd[a-z]", ATTR{queue/rotational}=="1", ATTR{queue/scheduler}="bfq"
   '';
  fileSystems."/".options = [ "noatime" "commit=60" ];

  boot.kernel.sysctl = {
    "vm.vfs_cache_pressure" = 50; 
    "vm.swappiness" = 150;        
  }; 

  # Enabling zram 
  services.zram-generator = {
    enable = true;
    settings = {
      zram0 = {
        zram-size = "ram";
        compression-algorithm = "zstd";
        swap-priority = 100;
        fs-type = "swap";
      };
    };
  };

  networking.hostName ="elderhailstorm";
  networking.networkmanager.enable = true;
   
  # Set your time zone.
  time.timeZone = "Asia/Manila";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_PH.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_PH.UTF-8";
    LC_IDENTIFICATION = "en_PH.UTF-8";
    LC_MEASUREMENT = "en_PH.UTF-8";
    LC_MONETARY = "en_PH.UTF-8";
    LC_NAME = "en_PH.UTF-8";
    LC_NUMERIC = "en_PH.UTF-8";
    LC_PAPER = "en_PH.UTF-8";
    LC_TELEPHONE = "en_PH.UTF-8";
    LC_TIME = "en_PH.UTF-8";
  };
}
