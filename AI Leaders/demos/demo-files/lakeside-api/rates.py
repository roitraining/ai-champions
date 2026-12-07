"""Shipping rate quotes for Lakeside Freight. A fictional sample project for teaching.

All names, rates, and rules here are invented.
"""

BASE_RATE_PER_KG = {"local": 1.20, "regional": 2.10, "national": 3.40}
FUEL_SURCHARGE_RATE = 0.12      # share of the base charge, every shipment
REMOTE_SURCHARGE_RATE = 0.20    # share of the base charge, remote addresses only
EXPRESS_MULTIPLIER = 1.5
MINIMUM_CHARGE = 8.00


def base_charge(weight_kg, zone):
    """Weight times the zone rate, never less than the minimum charge."""
    if weight_kg <= 0:
        raise ValueError("weight must be positive")
    if zone not in BASE_RATE_PER_KG:
        raise ValueError("unknown zone: %s" % zone)
    return max(weight_kg * BASE_RATE_PER_KG[zone], MINIMUM_CHARGE)


def surcharges(base, remote):
    """Fuel surcharge on every shipment, plus a remote surcharge when it applies."""
    total = base * FUEL_SURCHARGE_RATE
    if remote:
        total += base * REMOTE_SURCHARGE_RATE
    return total


def quote(weight_kg, zone, express=False, remote=False):
    """Total price for a shipment, rounded to two decimals."""
    base = base_charge(weight_kg, zone)
    if express:
        base = base * EXPRESS_MULTIPLIER
    return round(base + surcharges(base, remote), 2)
