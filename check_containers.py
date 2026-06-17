import os
import re

def check_container_blocks(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    i = 0
    while i < len(content):
        # Look for Container(
        if content[i:].startswith("Container("):
            start_index = i
            i += len("Container(")
            brace_level = 1
            block = ""
            
            # Find the end of this Container call
            while i < len(content) and brace_level > 0:
                char = content[i]
                if char == '(':
                    brace_level += 1
                elif char == ')':
                    brace_level -= 1
                
                # We only collect properties at the immediate child level of Container
                if brace_level == 1:
                    block += char
                i += 1
            
            # Check the collected block for direct conflicting properties
            # We look for color: and decoration: at the top level of the Container parentheses
            # Use regex to find them as key-value pairs (ignoring sub-nesting since we filtered 'block')
            if re.search(r'\bcolor\s*:', block) and re.search(r'\bdecoration\s*:', block):
                line_number = content.count('\n', 0, start_index) + 1
                print(f"!!! CONFLICT FOUND !!!")
                print(f"File: {path}")
                print(f"Line: {line_number}")
                print(f"Block content: {block.strip()}")
                print("-" * 40)
        else:
            i += 1

if __name__ == "__main__":
    for root, dirs, files in os.walk('lib'):
        for file in files:
            if file.endswith('.dart'):
                check_container_blocks(os.path.join(root, file))
