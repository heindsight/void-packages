#!/bin/sh

# Stage 1 runs after /run is mounted and before stage 2 starts the dbus service.
# 1Password requires the system bus directory to be owned by root.
install -m755 -o root -g root -d /run/dbus
