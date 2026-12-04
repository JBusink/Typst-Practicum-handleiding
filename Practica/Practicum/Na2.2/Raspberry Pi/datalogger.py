import time


class DataLogger:

    def __init__(self, bestandsnaam, kolommen):
        self.bestandsnaam = bestandsnaam
        self.kolommen = kolommen
        self.bestand = None
        self.starttijd = None

    def start(self):
        self.bestand = open(self.bestandsnaam, "w")

        header = ["t_s"] + self.kolommen
        self.bestand.write(",".join(header) + "\n")
        self.bestand.flush()

        self.starttijd = time.ticks_ms()

    def log(self, *waarden):

        if self.bestand is None:
            raise RuntimeError("Logger is niet gestart")

        if len(waarden) != len(self.kolommen):
            raise ValueError("Onjuist aantal meetwaarden")

        t = time.ticks_diff(
            time.ticks_ms(), self.starttijd
        ) / 1000

        data = [f"{t:.3f}"]

        for waarde in waarden:
            data.append(f"{waarde:.6f}")

        self.bestand.write(",".join(data) + "\n")
        self.bestand.flush()

    def stop(self):
        if self.bestand is not None:
            self.bestand.close()
            self.bestand = None