# Urbit for Apple Container and so on

A minimal Urbit Comet setup for Apple Silicon Macs using Apple Container works with Docker and Podman too ofc.

## Requirements

- Apple Silicon Mac with a macOS version supported by Apple Container.
- Apple Container: https://github.com/apple/container/releases
- Internet access.

## Start

```sh
chmod +x start.sh
./start.sh
container logs -f urbit
```

Once booted, stop following logs with Ctrl-C. For the first login, restart interactively:

```sh
container stop --time 60 urbit
container start -ai urbit
```

Enter `+code` in Dojo and save the access code privately. Enter `|exit` to shut down cleanly, then run `./start.sh` again.

Open http://127.0.0.1:8080 and log in. If available, use the Landscape Terminal for subsequent Dojo commands.

## Management

```sh
container ls -a
container logs -f urbit
container exec -it urbit bash
container stop --time 60 urbit
container start urbit
```

Prefer `|exit` in Dojo for clean shutdown. The Linux shell opened by `container exec` is not the existing Dojo session.

## Security and persistence

- 2 CPUs, 3 GB RAM; increase memory if booting fails due to resource constraints.
- Vere runs as a non-root user after initial volume ownership setup.
- Host HTTP publishing is restricted to 127.0.0.1; no UDP port is explicitly published.
- Pier persists in the `urbit-data` named volume. Never delete this volume unless you intend to destroy the ship. Back up the pier while the ship is stopped.
- No host home directory mounts, tmux, supervisor, or automatic Tailscale setup.
- This does not guarantee LAN isolation, VPN routing, or IP anonymity. Verify actual network exposure locally.
- Never share your access code or pier.

## Limitations

Verify the downloaded release before production use. Interrupted first-time boot may require manual recovery; the script never automatically deletes a pier.
