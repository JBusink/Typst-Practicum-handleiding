from machine import Pin, SoftI2C
from mcp4725 import MCP4725
from ina226 import INA226
from zonnecel import Zonnecel
import time

# Initialisatie hardware
i2c = SoftI2C(
    sda=Pin(20),
    scl=Pin(21),
    freq=100_000
)

dac = MCP4725(i2c, voeding=3.0)
ina = INA226(i2c, r_shunt=0.115)
meettijd = 0.05

cel = Zonnecel(dac, ina,meettijd=meettijd)

cel.reset()
time.sleep(1)

DAC_STAP = 4
try:
    for waarde in range(0, 4096, DAC_STAP):

        U_dac, U, I, P = cel.meet_werkpunt(waarde)

        print(U, I)

finally:
    cel.reset()