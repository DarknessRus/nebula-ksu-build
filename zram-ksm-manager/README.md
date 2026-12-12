# Nebula ZRAM + KSM manager

For the Nebula Prime+ / Realme 8i (`spaced`) kernel build.

## Install

1. Install and boot the matching `Nebula-Prime-KSUNext.zip` kernel first.
2. Install `Nebula-ZRAM-KSM-Manager.zip` as a KernelSU Next module.
3. Reboot once after installing the module.

## ZRAM compressor

The kernel already contains both LZ4 and ZSTD compression backends. LZ4 remains the default. In KernelSU Next, open this module and press **Action** to switch between LZ4 and ZSTD.

Switching a live zram device requires moving its pages back into RAM, resetting the device, and recreating swap. The action script therefore:
- checks available RAM against current zram swap usage and refuses when the margin is too small;
- preserves the configured zram size and swap priority;
- attempts to restore the previous compressor and swap if reinitialization fails.

Do not force a switch while the phone is under heavy memory pressure. A successful `swapoff` can still cause a temporary increase in RAM use.

The current compressor and available choices are visible in:

```sh
cat /sys/block/zram0/comp_algorithm
```

The action log is:

```sh
cat /data/adb/nebula-zram-ksm.log
```

## KSM test

KSM is compiled in but is **not enabled automatically**. Use a root shell:

- `ksm-on` — enable KSM with a conservative scan rate (100 pages/sec).
- `ksm-status` — show counters.
- `ksm-off` — stop scanning.

Compare `pages_sharing - pages_shared` to estimate pages saved by deduplication. Also monitor CPU use, battery drain, and responsiveness over the same workload with KSM off and on. If `pages_shared` stays at zero, the workload is not providing mergeable pages and KSM is not helping.

KSM is a test feature here; leave it off unless measurements show a real benefit.
