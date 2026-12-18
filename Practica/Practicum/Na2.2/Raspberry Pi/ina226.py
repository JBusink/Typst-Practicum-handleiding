class INA226:

    # Het adres kan per module verschillen. Geef het gescande adres mee in main.py.
    def __init__(self, i2c, adres=0x40, r_shunt=0.115):
        self.i2c = i2c
        self.adres = adres
        self.r_shunt = r_shunt

        self.i2c.writeto(
            self.adres, bytes([0x00, 0x47, 0x27])
        )

    def _read_reg(self, reg):
        self.i2c.writeto(self.adres, bytes([reg]))
        raw = self.i2c.readfrom(self.adres, 2)

        return (raw[0] << 8) | raw[1]

    def meet_spanning(self):
        raw = self._read_reg(0x02)

        return raw * 1.25e-3

    def meet_shuntspanning(self):
        raw = self._read_reg(0x01)

        if raw >= 32768:
            raw -= 65536

        return raw * 2.5e-6

    def meet_stroom(self):
        return self.meet_shuntspanning()*1000 / self.r_shunt

    def meet(self):
        U = self.meet_spanning()
        I = self.meet_stroom()

        return U, I
