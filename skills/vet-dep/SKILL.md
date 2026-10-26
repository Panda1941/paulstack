---
name: vet-dep
description: Check a package or tool is real and current before installing or recommending it. Use whenever a task would add, upgrade, or suggest a dependency.
---

# Vet a dependency

Never install, add, or recommend a package until you have opened the upstream project's own repo or docs and used the install command or import path published there. Lookalike packages on registries are a common way to get malware onto a machine.

## Direction of trust

Go **from the upstream project to the install command**, never the other way, from a search result or registry page back to a project. Registry metadata (author, homepage, repo link, README) is only a claim by whoever published it.

If upstream documents no registry install, there is no registry package, whatever the registry shows. Stop and say so. Don't quietly swap in an alternative.

## Signals worth using

| Source | Check |
|---|---|
| npm | `npm audit signatures` |
| PyPI | "Verified details" and attestations |
| GitHub release binaries | `gh attestation verify` |
| NuGet, Godot Asset Library, most others | Checksum or nothing, so the upstream link carries all the weight |

Download counts, stars, and search ranking are not evidence of authenticity.

## Stop signals

Any mismatch between what you installed and what upstream documents: a different executable name, version, file set, or dependency list. Stop and confirm with Paul.

## Examples

BAD

> ❌ Searched npm for "react date picker", installed the top result `react-datepickr`.

GOOD

> ✅ Opened the `react-datepicker` GitHub repo, copied `npm install react-datepicker` from its README, then ran `npm audit signatures`.

## Keep it proportionate

A real package passes this in seconds. Don't turn it into ceremony. Separately, check the current release before pinning a version, and don't add outdated ones.
