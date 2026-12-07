# lakeside-api (fictional sample project)

A tiny shipping-rate calculator for the fictional company Lakeside Freight. It exists only to give the demos something real to work on. Nothing here is a real company, rate, or rule.

Run the tests (Python 3.8 or later, standard library only):

```
python -m unittest discover -s tests
```

Files:

| File | What it holds |
|---|---|
| `rates.py` | Base charge, surcharges, and the `quote()` function |
| `tests/test_rates.py` | Seven tests for the current behavior |
| `.gitignore` | Keeps Python's `__pycache__` folders out of `git status` |
| `price_ladder.py` | Prints prices at 50 to 200 kg and says whether a heavier shipment ever costs less (Demos 2 and 4) |
