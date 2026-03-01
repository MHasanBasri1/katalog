
import os
import re

dir_path = 'lib'
hex_search = '0xFFFF9B44' 
hex_replace = '0xFF472183'

hex_search_2 = '0xFFFFE0B2'
hex_replace_2 = '0xFFD1C4E9'

hex_search_3 = '0xFFFFB74D'
hex_replace_3 = '0xFF673AB7'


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
                
