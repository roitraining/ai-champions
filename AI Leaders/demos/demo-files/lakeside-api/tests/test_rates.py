import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))

import rates


class BaseChargeTests(unittest.TestCase):
    def test_weight_times_zone_rate(self):
        self.assertAlmostEqual(rates.base_charge(10, "regional"), 21.00)

    def test_minimum_charge_applies_to_light_parcels(self):
        self.assertEqual(rates.base_charge(1, "local"), rates.MINIMUM_CHARGE)

    def test_rejects_zero_weight(self):
        with self.assertRaises(ValueError):
            rates.base_charge(0, "local")

    def test_rejects_unknown_zone(self):
        with self.assertRaises(ValueError):
            rates.base_charge(5, "orbital")


class QuoteTests(unittest.TestCase):
    def test_standard_quote_includes_fuel_surcharge(self):
        # base 21.00, fuel 12 percent = 2.52
        self.assertEqual(rates.quote(10, "regional"), 23.52)

    def test_remote_quote_adds_remote_surcharge(self):
        # base 21.00, fuel 2.52, remote 4.20
        self.assertEqual(rates.quote(10, "regional", remote=True), 27.72)

    def test_express_multiplies_before_surcharges(self):
        # base 21.00 * 1.5 = 31.50, fuel 3.78
        self.assertEqual(rates.quote(10, "regional", express=True), 35.28)


if __name__ == "__main__":
    unittest.main()
