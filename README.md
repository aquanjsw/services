# winsw services

Install the `winsw` v3 first, e.g. `scoop install -g versions/winsw-pre`

All the packages should be installed via `scoop install -g`

## Notes

**Clone this repository to a safe location as `winsw` needs these files at runtime.**

### tailscaled

The official service is `tailscale`, while this userspace service is `tailscaled`.

You may want to disable the official `tailscale` service: `sc.exe config tailscale start= disabled`

*This workaround would be deprecated if tailscale/tailscale#20142 is resolved.*
