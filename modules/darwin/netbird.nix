{ ... }:

{
  # Disabled: NetBird.app's own daemon already runs; two daemons clobber each other's routes/DNS.
  services.netbird.enable = false;
}
