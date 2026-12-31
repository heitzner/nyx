{ config, ... }:

{
  boot.kernelModules = [ "msr" ];

  services.throttled = {
    enable = true;
    extraConfig = ''
      [GENERAL]
      Enabled: True
      Sysfs_Power_Path: /sys/class/power_supply/AC*/online
      Autoreload: True

      [AC]
      # Update every 2s so the Embedded Controller cannot re-lock limits
      Update_Rate_s: 2
      # Sustained (PL1) and burst (PL2) power limits (stock is 15W/25W)
      PL1_Tdp_W: 25
      PL1_Duration_s: 28
      PL2_Tdp_W: 28
      PL2_Duration_s: 0.002
      # Thermal ceiling before throttling
      Trip_Temp_C: 90
      # Clear false throttle flags even on AC
      Disable_BDPROCHOT: True

      [BATTERY]
      # Poll frequently to fight the third-party battery's BD PROCHOT signal
      Update_Rate_s: 2
      # Keep wattage modest on battery so the replacement cells aren't overloaded
      PL1_Tdp_W: 15
      PL1_Duration_s: 28
      PL2_Tdp_W: 18
      PL2_Duration_s: 0.002
      Trip_Temp_C: 80
      # Fixes the 800 MHz lock caused by third-party batteries
      Disable_BDPROCHOT: True

      [UNDERVOLT]
      # Safe starting undervolt for Haswell (i7-4500U); lowers heat and power draw
      CORE: -50
      GPU: -30
      CACHE: -50
      UNCORE: -30
      ANALOGIO: 0
    '';
  };
}
