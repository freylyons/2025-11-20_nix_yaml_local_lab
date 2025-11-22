{
  network = {
    name = "game_server_network";
    subnet = "10.10.0.0/24";
    service_a_ip = "10.10.10.1";
    service_b_ip = "10.10.10.2";
  };
  profiles = {
    game_server = "game_server";
    other = "other";
  };
}
