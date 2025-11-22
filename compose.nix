let
  service_a = import ./services/service_a.nix;
  service_b = import ./services/service_b.nix;
  env = import ./env.nix;
in
{
  services = {
    service_a = service_a {
      profiles = [env.profiles.game_server];
      networks = {
        ${env.network.name} = {
            ipv4_address = env.network.service_a_ip;
          };
      };
    }; 
    
    service_b = service_b {
      profiles = [env.profiles.game_server];
      networks = {
        ${env.network.name} = {
          ipv4_address = env.network.service_b_ip;
        };
      };
    };
  };

  networks = {
    ${env.network.name} = {
      driver = "bridge";
    };
  };
}
