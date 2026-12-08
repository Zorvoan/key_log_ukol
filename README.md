<div align="center">

# ⌨️ Keylogger in Python

**Jednoduchý keylogger v Pythonu zaznamenávající stisky kláves do lokálního textového souboru.**

[![Python](https://img.shields.io/badge/Python-3.x-blue.svg)](https://www.python.org/)
[![pynput](https://img.shields.io/badge/pynput-keyboard-green.svg)](https://pypi.org/project/pynput/)
[![Účel](https://img.shields.io/badge/účel-vzdělávací-orange.svg)](#️-upozornění)

</div>

---

## 📖 O projektu

Tento program sleduje stisky kláves a průběžně je zapisuje do textového souboru
na disku. Vznikl jako **školní úkol** pro demonstraci práce s knihovnou
[`pynput`](https://pypi.org/project/pynput/) a událostmi klávesnice v Pythonu.

Program **nic neodesílá po síti ani e-mailem**, **neběží skrytě** a
**nespouští se sám po restartu počítače** — musí být spuštěn ručně a běží
jen v okně, ve kterém byl zapnut.

---

## ⚠️ Upozornění

> **Tento projekt slouží výhradně ke vzdělávacím účelům.**
>
> Keyloggery lze zneužít k neoprávněnému sledování, což je ve většině zemí
> **nezákonné a neetické**. Program spouštěj pouze na **vlastním počítači**,
> nebo tam, kde k tomu máš **výslovné povolení** vlastníka zařízení.
> Autor nenese odpovědnost za jakékoli zneužití.

---

## ✨ Vlastnosti

- 📝 Zaznamenává stisky kláves a ukládá je do textového souboru
- 🕒 Při každém spuštění zapíše do souboru časovou značku
- 🔤 Převádí speciální klávesy do čitelné podoby (mezera, Enter → nový řádek, …)
- 💾 Všechna data zůstávají **lokálně** — žádné odesílání ven
- 🪶 Minimální závislosti (pouze `pynput`)

---

## 📦 Požadavky

- **Python 3.x**
- Knihovna [`pynput`](https://pypi.org/project/pynput/) (viz `requirements.txt`)

---

## 🚀 Instalace a spuštění

**1. Naklonuj repozitář**
```bash
git clone https://github.com/Zorvoan/key_log_ukol.git
cd key_log_ukol
```

**2. Nainstaluj závislosti**
```bash
pip install -r requirements.txt
```

**3. Spusť program**
```bash
python Keylogger.py
```

Program běží, dokud ho neukončíš (`Ctrl + C` v konzoli nebo zavřením okna).
Zaznamenané klávesy najdeš v souboru `demo.txt` ve stejné složce.

### Spuštění na pozadí (bez okna)

Pokud chceš program spustit bez konzolového okna, použij `pythonw`:

```bash
pyw Keylogger.py
```

Nebo stačí dvojklik na přiložený soubor **`spustit_na_pozadi.bat`**.

**Ukončení:** Správce úloh (`Ctrl + Shift + Esc`) → záložka *Podrobnosti* →
proces `pythonw.exe` → *Ukončit úlohu*.

> ⚠️ Bez okna o běhu programu nikdo u počítače neví. Používej ho proto jen na
> vlastním počítači, nebo tam, kde k tomu máš výslovné povolení.

### Vytvoření samostatného `.exe`

Chceš-li z programu udělat jeden spustitelný soubor, který se ve Správci úloh
zobrazí pod vlastním názvem (např. `keylogger.exe`) místo `pythonw.exe`,
použij [PyInstaller](https://pyinstaller.org/):

```bash
pip install pyinstaller
```
```bash
pyinstaller --onefile --noconsole --name keylogger Keylogger.py
```

Hotový soubor najdeš v `dist\keylogger.exe`. Nebo stačí dvojklik na přiložený
**`vytvorit_exe.bat`**.

#### Vlastní ikona

1. Připrav si obrázek ve formátu **`.ico`** (klasický Windows formát ikon).
   `.png` nebo `.jpg` můžeš převést např. některým online převodníkem
   (hledej „png to ico").
2. Ulož ho do složky projektu pod názvem **`icona.ico`** — přiložený
   `vytvorit_exe.bat` si ho pak automaticky použije.

Ručně přes PyInstaller:
```bash
pyinstaller --onefile --noconsole --name keylogger --icon icona.ico Keylogger.py
```

> 💡 Pokud se ve Windows ikona hned nezmění, bývá to cache Průzkumníka —
> pomůže odhlášení/přihlášení nebo restart.

> Název i ikonu zvol poctivě tak, aby odpovídaly tomu, co program dělá —
> ne aby se vydával za jiný známý program. Maskování sledovacího nástroje za
> neškodnou aplikaci je technika malwaru a tento projekt ji záměrně nepodporuje.

---

## ⚙️ Konfigurace

Nastavení se nachází v souboru [`constant.py`](constant.py):

| Proměnná        | Popis                                   | Výchozí hodnota |
|-----------------|-----------------------------------------|-----------------|
| `txt_file_path` | Cesta k výstupnímu souboru se záznamy   | `"demo.txt"`    |
| `user_name`     | Jmenovka počítače / uživatele (jen info) | `"test_PC"`     |

Příklad změny výstupního souboru:
```python
txt_file_path = "zaznam.txt"
```

---

## 🗂️ Struktura projektu

```
key_log_ukol/
├── Keylogger.py                 # hlavní program – odchyt a zápis kláves
├── constant.py                  # konfigurace (cesta k souboru, jmenovka)
├── requirements.txt             # seznam závislostí
├── my_notes_pynput_library.py   # pomocné poznámky k pynput (nepoužívá se při běhu)
└── README.md
```

---

## 🔍 Jak to funguje

1. Po spuštění program zapíše do výstupního souboru časovou značku začátku záznamu.
2. Pomocí `pynput.keyboard.Listener` naslouchá stiskům kláves.
3. Každý stisk převede na znak (speciální klávesy jako `Key.space` nebo
   `Key.enter` nahradí mezerou / novým řádkem) a připojí ho do textového souboru.
4. Běží tak dlouho, dokud ho ručně neukončíš.

---

## 🛑 Ukončení

- **Konzole:** stiskni `Ctrl + C` v okně, kde program běží.
- **Okno:** jednoduše ho zavři.

Program se po restartu počítače **sám nespustí** — žádný automatický start
není nastaven.

---

<div align="center">
<sub>Vytvořeno jako školní úkol · pouze pro vzdělávací účely</sub>
</div>
