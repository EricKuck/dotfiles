{ config, osConfig, ... }:
let
  NAVIDROME_CONTAINER_PATH = "${osConfig.meta.containerData}/navidrome";
  AURRAL_CONTAINER_PATH = "${osConfig.meta.containerData}/aurral";
in
{
  quadlets = {
    containers = {
      navidrome = {
        containerConfig = {
          image = "docker.io/deluan/navidrome:latest";
          name = "navidrome";
          autoUpdate = "registry";
          volumes = [
            "${NAVIDROME_CONTAINER_PATH}/data:/data"
            "/kuckyjar/media/Music:/music"
          ];
          publishPorts = [
            "${toString osConfig.ports.navidrome}:4533"
          ];
          labels = [
            "caddy.enable=true"
            "caddy.host=navidrome.kuck.ing"
          ];
          user = osConfig.serviceOwners.arr;
        };
        serviceConfig = {
          Restart = "always";
        };
      };

      aurral = {
        containerConfig = {
          image = "ghcr.io/lklynet/aurral:latest";
          name = "aurral";
          autoUpdate = "registry";
          volumes = [
            "${AURRAL_CONTAINER_PATH}/data:/data"
            "${AURRAL_CONTAINER_PATH}/config:/config"
            "${osConfig.meta.containerData}/qbittorrent/downloads:/torrent_downloads"
            "${osConfig.meta.containerData}/sabnzbd/downloads:/nzb_downloads"
            "/kuckyjar/media/Music:/music"
          ];
          publishPorts = [
            "${toString osConfig.ports.aurral}:3001"
          ];
          labels = [
            "caddy.enable=true"
            "caddy.host=aurral.kuck.ing"
          ];
          user = osConfig.serviceOwners.arr;
        };
        serviceConfig = {
          Restart = "always";
        };
      };
    };
  };
}
