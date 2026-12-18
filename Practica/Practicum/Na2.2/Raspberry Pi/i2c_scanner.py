from machine import Pin, I2C

# Test alleen de zonnecelprint met de zonnecel losgekoppeld.
# De Pico heeft GPIO 0 t/m 22 en 26 t/m 28 op de headers.
PICO_GPIO_PINNEN = list(range(23)) + [26, 27, 28]
MOGELIJKE_BUSSEN = [0, 1]

print("--- Start Raspberry Pi Pico I2C-scanner ---")
print("Alle pincombinaties worden getest. Dit kan even duren.")
gevonden_combinaties = 0

for bus in MOGELIJKE_BUSSEN:
    for sda_pin in PICO_GPIO_PINNEN:
        for scl_pin in PICO_GPIO_PINNEN:
            if sda_pin == scl_pin:
                continue
            try:
                i2c = I2C(bus, sda=Pin(sda_pin), scl=Pin(scl_pin), freq=100000)
            except ValueError:
                # Deze pincombinatie past niet bij de gekozen hardwarebus.
                continue

            try:
                apparaten = i2c.scan()
                if apparaten:
                    print("\n[GEVONDEN] Werkende I2C-combinatie")
                    print(f"  Bus: I2C({bus})")
                    print(f"  SDA: Pin({sda_pin})")
                    print(f"  SCL: Pin({scl_pin})")
                    print("  Adres(sen):", [hex(adres) for adres in apparaten])
                    gevonden_combinaties += 1
            except OSError as fout:
                print("Scanfout op bus, SDA, SCL:", bus, sda_pin, scl_pin, fout)
            finally:
                # Geef de pinnen vrij voordat de volgende combinatie start.
                Pin(sda_pin, Pin.IN)
                Pin(scl_pin, Pin.IN)

print("\n--- Scan voltooid ---")
if gevonden_combinaties == 0:
    print("Geen apparaten gevonden. Controleer 3V3, GND, SDA en SCL.")
else:
    print("Aantal werkende combinaties:", gevonden_combinaties)
