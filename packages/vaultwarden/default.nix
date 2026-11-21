{ configPath, ... }:

let
  backupDir = "${configPath}/packages/vaultwarden/backup";
in
{
  services.vaultwarden = {
    enable = true;
    config = {
      DATABASE_URL = "${backupDir}/db.sqlite3";
      ROCKET_TLS = "{certs=${./certs/localhost.pem},key=${./certs/localhost-key.pem}}";
      ROCKET_ADDRESS = "127.0.0.1";
      ROCKET_PORT = 8000;
    };
  };

  systemd.services.vaultwarden.serviceConfig = {
    ReadWritePaths = [ backupDir ];
  };
}
