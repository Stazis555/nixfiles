{ ... }: {
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ]; # Or use your specific keyboard ID from keyd monitor
        settings = {
          main = {
            # Replace 'sleep' or 'power' with the exact key name detected by keyd monitor
            sleep = "noop";
            power = "noop";
          };
        };
      };
    };
  };
}
