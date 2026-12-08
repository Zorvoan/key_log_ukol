# Keylogger-in-Python

Jednoduchý keylogger v Pythonu pro školní účely. Zaznamenává stisky kláves
a ukládá je do textového souboru na disku. **Nic neodesílá po síti ani
e-mailem a nespouští se sám po restartu počítače** – musí se spustit ručně.

### ⚠️ Upozornění

**Tento projekt je pouze pro vzdělávací účely.** Keyloggery lze zneužít,
což je nezákonné a neetické. Spouštěj ho jen na vlastním počítači, nebo tam,
kde k tomu máš výslovné povolení.

## Co to umí
- Zaznamenává stisky kláves
- Ukládá je do textového souboru (viz `txt_file_path` v `constant.py`)
- Ke každému spuštění přidá do souboru časovou značku

## Požadavky
- Python 3.x
- knihovna `pynput`

## Instalace
```bash
pip install -r requirements.txt
```

## Spuštění
```bash
python Keylogger.py
```
Program běží, dokud ho neukončíš (např. `Ctrl + C` v konzoli, nebo zavřením
okna). Zaznamenané klávesy najdeš v souboru `demo.txt` ve stejné složce.

## Konfigurace
V souboru `constant.py` můžeš změnit název výstupního souboru:
```python
txt_file_path = "demo.txt"
```
