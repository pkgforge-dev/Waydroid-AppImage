#!/usr/bin/env python3
# Exit 0 if the waydroid container service owns its name on the system bus.
# 'waydroid status' cannot tell, it prints the container state only
# while a session exists.
import sys

import dbus

try:
    running = dbus.SystemBus().name_has_owner("id.waydro.Container")
except dbus.DBusException as e:
    print("Cannot query the system bus: {}".format(e), file=sys.stderr)
    sys.exit(2)

sys.exit(0 if running else 1)
