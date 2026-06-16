# winsw services

Install the `winsw` v3 first, e.g. `scoop install -g versions/winsw-pre`

All the packages should be installed via `scoop install -g`

## Notes

### tailscaled

The official service is `tailscale`, while this userspace service is `tailscaled`.

You may want to disable the official `tailscale` service: `sc.exe config tailscale start= disabled`
