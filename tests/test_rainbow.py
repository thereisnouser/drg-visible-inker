import math
import unittest


def rainbow(t, u, rim=0.0):
    phase = (t / 4.0 + u) % 1.0
    rgb = [
        0.5 + 0.5 * math.cos(math.tau * phase + offset)
        for offset in (0.0, 2 * math.tau / 3, math.tau / 3)
    ]
    return tuple((0.1 + 0.9 * c) * (0.6 + 2.0 * rim) for c in rgb)


class RainbowTests(unittest.TestCase):
    def test_periodic_time(self):
        for t in (0.0, 0.123, 3.999, 12.5):
            for a, b in zip(rainbow(t, 0.23), rainbow(t + 4.0, 0.23)):
                self.assertAlmostEqual(a, b)

    def test_spatial_variation(self):
        self.assertNotEqual(rainbow(0, 0), rainbow(0, 0.3))

    def test_bounds_and_rim(self):
        for i in range(361):
            base, rim = rainbow(i / 90, 0.5), rainbow(i / 90, 0.5, 1)
            self.assertTrue(all(0.0 <= c <= 2.6 + 1e-9 for c in rim))
            self.assertTrue(all(b <= r for b, r in zip(base, rim)))

    def test_seam(self):
        for a, b in zip(rainbow(4 - 1e-6, 0), rainbow(0, 0)):
            self.assertLess(abs(a - b), 2e-6)


if __name__ == "__main__":
    unittest.main()
