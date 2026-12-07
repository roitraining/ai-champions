"""Prints what a regional shipment costs at a few weights, so you can see how the price moves as weight grows."""
import rates

WEIGHTS = [50, 99, 100, 101, 102, 150, 200]

print("Weight    Price (regional, standard)")
previous = None
lower = False
for kg in WEIGHTS:
    price = rates.quote(kg, "regional")
    note = ""
    if previous is not None and price < previous:
        note = "   <-- LOWER than the row above"
        lower = True
    print("%4d kg   $%8.2f%s" % (kg, price, note))
    previous = price
print()
print("RULE BROKEN: a heavier shipment costs less." if lower else "Rule holds: every row costs at least as much as the row above.")