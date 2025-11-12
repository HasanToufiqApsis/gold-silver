import os
import re

def remove_comments_from_file(file_path):
    with open(file_path, 'r', encoding='utf-8') as file:
        content = file.read()
    
    # Remove single line comments that start with //
    content = re.sub(r'^\s*//.*$', '', content, flags=re.MULTILINE)
    
    # Remove inline comments that start with // but preserve strings
    lines = content.split('\n')
    cleaned_lines = []
    
    for line in lines:
        # Check if line contains // comment
        if '//' in line:
            # Simple check - if // is not inside quotes, remove it
            in_string = False
            quote_char = None
            i = 0
            while i < len(line):
                char = line[i]
                if char in ['"', "'"] and (i == 0 or line[i-1] != '\\'):
                    if not in_string:
                        in_string = True
                        quote_char = char
                    elif char == quote_char:
                        in_string = False
                        quote_char = None
                elif char == '/' and i < len(line) - 1 and line[i+1] == '/' and not in_string:
                    line = line[:i].rstrip()
                    break
                i += 1
        cleaned_lines.append(line)
    
    content = '\n'.join(cleaned_lines)
    
    # Remove empty lines that were left after comment removal
    content = re.sub(r'\n\s*\n\s*\n', '\n\n', content)
    
    with open(file_path, 'w', encoding='utf-8') as file:
        file.write(content)

# Get all dart files in modules directory
modules_dir = r'c:\Users\hasan.toufiq\StudioProjects\gold_and_silver\lib\modules'

for root, dirs, files in os.walk(modules_dir):
    for file in files:
        if file.endswith('.dart'):
            file_path = os.path.join(root, file)
            print(f"Processing: {file_path}")
            remove_comments_from_file(file_path)

print("All comments removed from dart files!")