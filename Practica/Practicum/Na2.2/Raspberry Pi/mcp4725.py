class MCP4725:

    # Het adres kan per module verschillen. Geef het gescande adres mee in main.py.
    def __init__(self, i2c, adres=0x60, voeding=3.0):
        self.i2c = i2c
        self.adres = adres
        self.voeding = voeding

    def set_dac(self, waarde):
        waarde = max(0, min(4095, int(waarde)))

        high = (waarde >> 4) & 0xFF
        low = (waarde << 4) & 0xFF

        self.i2c.writeto(
            self.adres, bytes([0x40, high, low])
        )

        return self.voeding * waarde / 4096

    def set_voltage(self, spanning):
        waarde = round(4096 * spanning / self.voeding)
        return self.set_dac(waarde)

    def reset(self):
        self.set_dac(0)
