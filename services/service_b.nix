{ profiles ? {}
, networks ? {}
}:
{
  image = "pufferpanel/pufferpanel";
  profiles = profiles;
  networks = networks;
} 
