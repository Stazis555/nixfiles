{ config, ... }: {
  # Launch JACK applications with `pw-jack <program>`.
  environment.systemPackages = [ config.services.pipewire.package.jack ];

  services = {
    pipewire = {
      enable = true;
      audio.enable = true;
      pulse.enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      # extraConfig = {
      #   pipewire."quantum.conf" = {
      #     "context.properties" = {
      #       "default.clock.min-quantum" = 1024;
      #       "default.clock.rate" = 48000;
      #     };
      #   };
      #   pipewire-pulse."92-low-latency" = {
      #     "pulse.properties" = {
      #       # Sets a stable 21ms minimum buffer to prevent dropouts
      #       "pulse.min.req" = "1024/48000";
      #       "pulse.min.quantum" = "1024/48000";
      #     };
      #   };
      # };
    };
  };
}
