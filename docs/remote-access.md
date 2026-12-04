# Remote access

Do not forward ports `8096`, `5055`, `7878`, `8989`, `9696` or `6767` on the router.

## Recommended approach: Tailscale

Tailscale is preferable to a public reverse proxy for the initial deployment.

- Install Tailscale on the NAS and the Android/Windows clients.
- Keep administration services tailnet-only.
- Jellyfin can be reached with a Jellyfin client over the tailnet.
- LG webOS generally cannot run Tailscale directly. Use a client/device that can
  join the tailnet, or keep the LG access on the LAN.
- Do not assume Nuvio's Jellyfin integration works outside an exact tested build.

LG Tailscale support must be verified from the TV model and firmware before using
it as a remote requirement.

## HTTPS reverse proxy

A reverse proxy may be considered only after Tailscale validation. It must:

- expose only Jellyfin or Jellyseerr;
- never expose Radarr, Sonarr, Prowlarr or Bazarr publicly;
- use a valid certificate;
- enforce authentication;
- be limited to approved IP or tailnet routes;
- add Jellyfin known-proxy settings.

No reverse proxy or public DNS record is included in the initial Compose stack.
