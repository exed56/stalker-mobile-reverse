import re, os, sys, collections, subprocess

lib = sys.argv[1]
syms = open(f'analysis/{lib}.syms').read().split('\n')
dem = subprocess.run(['c++filt'], input='\n'.join(syms), text=True, capture_output=True).stdout.split('\n')

def split_sym(s):
    # strip return? demangled has no return type
    m = re.match(r'^(.*?)(\((.*)\))( const)?$', s)
    if not m: return None
    pre = m.group(1)
    args = m.group(3)
    parts = pre.split('::')
    if len(parts) < 2: return None
    meth = parts[-1]
    owner = '::'.join(parts[:-1])
    return owner, meth, args

classes = collections.defaultdict(list)
free = []
for s in dem:
    if not s or s.startswith('Java_') or 'operator' in s:
        pass
    r = split_sym(s)
    if r:
        owner, meth, args = r
        classes[owner].append((meth,args))
    else:
        free.append(s)

print('classes', len(classes), 'free', len(free))
os.makedirs(f'analysis/{lib}_classes', exist_ok=True)
with open(f'analysis/{lib}.classes.txt','w') as f:
    for owner in sorted(classes, key=lambda x: x.lower()):
        f.write(f'{owner}\t{len(classes[owner])}\n')
with open(f'analysis/{lib}.free_functions.txt','w') as f:
    f.write('\n'.join(sorted(set(free))))
with open(f'analysis/{lib}.class_methods.txt','w') as f:
    for owner in sorted(classes, key=lambda x: x.lower()):
        f.write(f'\n===== {owner} ({len(classes[owner])}) =====\n')
        for meth,args in sorted(set(classes[owner])):
            f.write(f'  {meth}({args})\n')
