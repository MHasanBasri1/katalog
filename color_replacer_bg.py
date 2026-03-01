
import os
import re

dir_path = 'lib'
hex_search = '0xFFFCF6ED'  
hex_replace = '0xFFF5F7FA' 


# Also do the 0xFFFDF7F3 in main.dart
hex_search_2 = '0xFFFDF7F3'
hex_replace_2 = '0xFFF5F7FA'



for root, dirs, files in os.walk(dir_path):
    for file in files:
        if file.endswith('.dart'):
            with open(os.path.join(root, file), 'r') as f:
                content = f.read()
            
            content = content.replace(hex_search, hex_replace)
            content = content.replace(hex_search_2, hex_replace_2)
            
            with open(os.path.join(root, file), 'w') as f:
                f.write(content)
