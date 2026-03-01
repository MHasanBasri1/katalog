
import os
import re

dir_path = 'lib'
hex_search = '0xFF472183'  # Deep Purple / Violet
hex_replace = '0xFF1976D2' # Blue 700 (Dominan Biru, tapi kaya)

hex_search_2 = '0xFFD1C4E9' # Soft Lavender
hex_replace_2 = '0xFFBBDEFB' # Blue 100 (Biru muda sebagai aksen)

hex_search_3 = '0xFF673AB7' # Vibrant Purple
hex_replace_3 = '0xFF2196F3' # Blue 500 (Biru solid untuk gradasi/light)

for root, dirs, files in os.walk(dir_path):
    for file in files:
        if file.endswith('.dart'):
            with open(os.path.join(root, file), 'r') as f:
                content = f.read()
            
            content = content.replace(hex_search, hex_replace)
            content = content.replace(hex_search_2, hex_replace_2)
            content = content.replace(hex_search_3, hex_replace_3)
            
            with open(os.path.join(root, file), 'w') as f:
                f.write(content)
