# nazev PC / uzivatele jen pro info v nazvu zaznamu
user_name = "test_PC"

# soubor, do ktereho se ukladaji zaznamy klaves
#
# POZOR na cesty ve Windows: zpetne lomitko \ je v Pythonu zacatek
# escape sekvence (napr. \n, \t), takze "C:\slozka\soubor.txt" vyvola
# SyntaxWarning. Pouzij nekterou z techto variant:
#   txt_file_path = r"C:\slozka\soubor.txt"     # raw string (pred uvozovky dej r)
#   txt_file_path = "C:/slozka/soubor.txt"      # dopredna lomitka funguji taky
#   txt_file_path = "C:\\slozka\\soubor.txt"    # zdvojena zpetna lomitka
txt_file_path = "demo.txt"
