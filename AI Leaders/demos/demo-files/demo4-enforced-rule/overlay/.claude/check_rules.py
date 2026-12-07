"""Pricing rule check. It runs by itself after every edit. The rule: a heavier shipment must never cost less than a lighter one."""
import os
import sys

sys.path.insert(0, os.getcwd())
try:
    import rates

    broken = None
    for zone in rates.BASE_RATE_PER_KG:
        for express in (False, True):
            for remote in (False, True):
                previous = rates.quote(1, zone, express=express, remote=remote)
                for kg in range(2, 1001):
                    current = rates.quote(kg, zone, express=express, remote=remote)
                    if current < previous and broken is None:
                        broken = (zone, kg - 1, previous, kg, current)
                    previous = current
    if broken:
        zone, light, light_price, heavy, heavy_price = broken
        sys.stderr.write(
            "RULE BROKEN: a heavier shipment must never cost less. "
            "A %d kg %s shipment costs $%.2f but a %d kg shipment costs only $%.2f. "
            "Change the code so this rule holds, then the check runs again.\n"
            % (light, zone, light_price, heavy, heavy_price)
        )
        sys.exit(2)
except SystemExit:
    raise
except Exception as error:
    sys.stderr.write("RULE CHECK COULD NOT RUN: %s\n" % error)
    sys.exit(2)