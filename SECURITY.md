# Security Policy

## Scope & Honest Boundaries
- **2D Planisphere (Niri):** Trust Domain window borders are visual cues enforced by the Wayland compositor, **not** kernel-level sandbox boundaries.
- **VM Lab:** QEMU user-mode networking binds SSH forwarding exclusively to `127.0.0.1:2222`. Default VM credentials (`spheradian` / `spheradian`) are strictly for local ephemeral testing and must never be exposed on a network or reused in production.

## Reporting a Vulnerability
Do not open public issues for security vulnerabilities. Report privately to the repository maintainer (`mendsec`).
