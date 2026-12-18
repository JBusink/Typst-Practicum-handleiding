from machine import Pin, SoftI2C
from mcp4725 import MCP4725
from ina226 import INA226
from zonnecel import Zonnecel
import time

# Waarschuwing: de I2C-adressen kunnen per opstelling verschillen.
# Controleer de GPIO's en adressen met i2c_scanner.py (bijlage F).
SDA_PIN = 20
SCL_PIN = 21
DAC_ADRES = 0x60  # MCP4725
INA_ADRES = 0x40  # INA226

i2c = SoftI2C(sda=Pin(SDA_PIN), scl=Pin(SCL_PIN), freq=100_000)
adressen = i2c.scan()
print("Gevonden I2C-adressen:", [hex(a) for a in adressen])
if not (0x60 <= DAC_ADRES <= 0x67 and 0x40 <= INA_ADRES <= 0x4F):
    raise ValueError("Controleer de toewijzing van de DAC en de INA226.")
if DAC_ADRES not in adressen or INA_ADRES not in adressen:
    raise RuntimeError("Controleer pinnen en adressen met i2c_scanner.py.")

dac = MCP4725(i2c, adres=DAC_ADRES, voeding=3.0)
ina = INA226(i2c, adres=INA_ADRES, r_shunt=0.115)
meettijd = 0.05
cel = Zonnecel(dac, ina, meettijd=meettijd)
cel.reset()
time.sleep(1)
print("Initialisatie voltooid. DAC-code: 0")

# %% Meetreeks
DAC_STAP = 4
try:
    for waarde in range(0, 4096, DAC_STAP):
        U_dac, U, I, P = cel.meet_werkpunt(waarde)
        print(waarde, U, I)
finally:
    cel.reset()
