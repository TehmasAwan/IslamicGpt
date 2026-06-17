import os
import re

def check_file(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Simple recursive descent-ish parser to find top-level arguments of Container(...)
    start = 0
    while True:
        match = re.search(r'Container\s*\(', content[start:])
        if not match: break
        
        m_start = start + match.start()
        i = m_start + len(match.group())
        
        brace_level = 1
        block = ""
        while i < len(content) and brace_level > 0:
            char = content[i]
            if char == '(': brace_level += 1
            elif char == ')': brace_level -= 1
            
            if brace_level == 1 and char != ')':
                block += char
            i += 1
        
        # block contains arguments at the top-level of Container
        # We need to split them by comma but respect sub-parens
        args = []
        current = ""
        nested = 0
        for char in block:
            if char == ',' and nested == 0:
                args.append(current.strip())
                current = ""
            else:
                if char == '(': nested += 1
                elif char == ')': nested -= 1
                current += char
        args.append(current.strip())
        
        has_color = False
        has_decoration = False
        for arg in args:
            # We look for 'color:' and 'decoration:' being the start of the argument
            if re.match(r'^color\s*:', arg): has_color = True
            if re.match(r'^decoration\s*:', arg): has_decoration = True
            
        if has_color and has_decoration:
            line_num = content.count('\n', 0, m_start) + 1
            print(f"!!! REAL CONFLICT FOUND !!!")
            print(f"File: {path}")
            print(f"Line: {line_num}")
            print(f"Args: {block.strip()}")
            print("-" * 50)
            
        start = i

if __name__ == "__main__":
    for root, dirs, files in os.walk('lib'):
        for file in files:
            if file.endswith('.dart'):
                check_file(os.path.join(root, file))
