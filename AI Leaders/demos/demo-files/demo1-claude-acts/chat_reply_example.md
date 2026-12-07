# What chat said (example)

The same request, sent to Claude in a chat with no access to our files. Captured 6 Dec 2026. Wording changes every time.

---

Here's the change. It goes in `surcharges` — cap the combined total at 25% of the base before returning:

```python
SURCHARGE_CAP_RATE = 0.25        # combined fuel + remote surcharges, max share of base


def surcharges(base, remote):
    """Fuel surcharge on every shipment, plus a remote surcharge when it applies.

    The combined surcharges are capped at 25% of the base charge.
    """
    total = base * FUEL_SURCHARGE_RATE
    if remote:
        total += base * REMOTE_SURCHARGE_RATE
    return min(total, base * SURCHARGE_CAP_RATE)
```

A couple of things worth flagging:

**The cap only ever bites when `remote` is true.** Fuel alone is 12%, and fuel + remote is 32%, which the cap trims to 25%. So for remote shipments the remote surcharge effectively becomes 13% of base instead of 20%. For non-remote shipments nothing changes. That matches "cap the *combined* fuel and remote surcharges," but confirm that's the intent and not, say, capping each separately.

**The cap is applied to `base` as passed in,** which for express shipments is already the 1.5×-multiplied figure (that's how `quote` calls it). So the 25% is of the express-inflated base. That's consistent with how the existing surcharges already work, so I kept it that way — but if the cap was meant to track the pre-express base, that's a different change in `quote`.

I couldn't edit the file directly since it's pasted rather than on disk here — paste this in over the existing `surcharges`, and add the constant near the other rate constants at the top.

---

**What changed on this computer: nothing.** Someone still has to paste this in, run the tests, and check the price.
