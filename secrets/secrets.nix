let
  user = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB6C6X2ih1sn+oJ0oJck5DJAEVq+vH+4cp56odfllHjX agenix-secrets"; # 公钥
in
{
  "user-password.age".publicKeys = [ user ];
  "firefox-master.age".publicKeys = [ user ];
  "thunderbird-master.age".publicKeys = [ user ];
}