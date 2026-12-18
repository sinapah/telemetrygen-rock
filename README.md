# telemetrygen rock

OCI rock for [`telemetrygen`](https://github.com/open-telemetry/opentelemetry-collector-contrib/tree/main/cmd/telemetrygen) from `open-telemetry/opentelemetry-collector-contrib`, built from upstream tag `v0.167.0` on `ubuntu@26.04` (amd64).

## Layout

- `0.167/rockcraft.yaml`: rock definition for the `0.167` line (`version: "0.167.0"`).
- `rocks.just`, `spread.yaml`: centralized files from `canonical/observability`, refreshed with `just refresh`. Do not edit by hand.
- `justfile`: local overrides (`source_repo`, `test`).

## Usage

```
just pack 0.167        # rockcraft pack
just clean 0.167       # rockcraft clean
just test 0.167        # no-op, no tests defined yet
```

Run the image:

```
docker run --rm rockcraft-test:latest --help
docker run --rm rockcraft-test:latest traces --help
```

The entrypoint is `/usr/bin/telemetrygen`; there is no Pebble service.
