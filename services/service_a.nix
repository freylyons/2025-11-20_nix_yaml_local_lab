{ data_volume ? "./data"
, letsencrypt_volume ? "./letsencrypt"
, timezone ? "Europe/London"
, restart ? "unless-stopped"
, profiles ? {}
, networks ? {}
}:
{
  image = "jc21/nginx-proxy-manager:latest";
  restart = restart;
  environment = {
    TZ = timezone;
  };
  ports = [
    "80:80"
    "81:81"
    "443:443"
  ];
  volumes = [
    "${data_volume}:/data"
    "${letsencrypt_volume}:/etc/letsencrypt"
  ];
  profiles = profiles;
  networks = networks;
}
