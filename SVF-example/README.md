# SVF driver

Use the [AE-2 installation guide](../scripts/BUILD.md) to acquire the pinned native dependencies, build the driver out of source, and verify its operational outputs. The installed entry point is `bin/svf-example` inside the prefix. It uses the bundled external API payload and resolves the runtime libraries relative to the prefix. Run standalone fixtures from a private working directory since SVF can write auxiliary files alongside the input IR and into the working directory.

The historical binary at `src/svf-example` is retained for reference replay. AE-2 writes the new executable to the build and installation directories. The original workstation build records are under [reference-results/toolchain](../reference-results/toolchain).
