import os
import re

def parse_container_args(content, start_index):
    i = start_index + len("Container(")
    brace_level = 1
    block = ""
    while i < len(content) and brace_level > 0:
        char = content[i]
        if char == '(': brace_level += 1
        elif char == ')': brace_level -= 1
        if brace_level == 1:
            block += char
        i += 1
    
    # Split by top-level commas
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
    return [a for a in args if a]

def find_all_containers(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    start = 0
    while True:
        match = re.search(r'Container\s*\(', content[start:])
        if not match: break
        
        m_start = start + match.start()
        args = parse_container_args(content, m_start)
        
        has_color = any(a.startswith('color:') for a in args)
        has_decoration = any(a.startswith('decoration:') for a in args)
        
        if has_color and has_decoration:
            line = content.count('\n', 0, m_start) + 1
            print(f"!!! CONFLICT AT {path}:{line} !!!")
            for a in args:
                print(f"  {a}")
            print("-" * 30)
        
        start = m_start + 1

if __name__ == "__main__":
    for root, dirs, files in os.walk('lib'):
        for file in files:
            if file.endswith('.dart'):
                find_all_containers(os.path.join(root, file))
