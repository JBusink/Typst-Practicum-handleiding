import time


class Zonnecel:

    def __init__(self, dac, ina, meettijd=0.01):
        self.dac = dac
        self.ina = ina
        self.meettijd = meettijd

    def stel_belasting_in(self, waarde):
        return self.dac.set_dac(waarde)

    def meet_spanning(self):
        U = self.ina.meet_spanning()

        return max(0.0, U)

    def meet_stroom(self):
        I = self.ina.meet_stroom()

        return max(0.0, I)

    def meet(self):
        U = self.meet_spanning()
        I = self.meet_stroom()
        P = U * I

        return U, I, P

    def meet_werkpunt(self, waarde):
        U_dac = self.stel_belasting_in(waarde)

        time.sleep(self.meettijd)

        U, I, P = self.meet()

        return U_dac, U, I, P

    def reset(self):
        self.dac.reset()