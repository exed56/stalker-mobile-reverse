# Проверка шейдеров GL солянки на Маке: те же вставки файлов и правки текста, что делает rgl_shaders.cpp
import re, sys, os, subprocess, tempfile
NF, GL, CPP = sys.argv[1], sys.argv[2], sys.argv[3]
files = sys.argv[4:]
src = open(CPP, encoding='utf-8', errors='replace').read()
pairs = []
for m in re.finditer(r'replaceAll\(content,\s*("(?:[^"\\]|\\.)*")\s*,\s*("(?:[^"\\]|\\.)*")\s*\);', src):
    dec = lambda s: bytes(s[1:-1], 'utf-8').decode('unicode_escape')
    pairs.append((dec(m.group(1)), dec(m.group(2))))
def load(name):
    for d in (NF, GL):
        p = os.path.join(d, name.replace('\\', '/'))
        if os.path.exists(p):
            return open(p, encoding='utf-8', errors='replace').read()
    raise FileNotFoundError(name)
def expand(text, depth=0):
    for a, b in pairs: text = text.replace(a, b)
    out = []
    pos = 0
    for m in re.finditer(r'#include\s*"([^"]+)"', text):
        out.append(text[pos:m.start()]); out.append(expand(load(m.group(1)), depth+1)); pos = m.end()
    out.append(text[pos:])
    return '\n'.join(out)
pre = """#version 320 es
precision highp float;
precision highp int;
precision highp sampler2D;
precision highp sampler3D;
precision highp samplerCube;
precision highp sampler2DShadow;
#define SMAP_size 2048
#define FP16_FILTER 1
#define FP16_BLEND 1
#define USE_HWSMAP 1
#define USE_BRANCHING 1
#define SKIN_NONE 1
"""
bad = 0
for f in files:
    stage = 'frag' if f.endswith('.ps') else 'vert'
    try:
        body = pre + expand(load(os.path.basename(f)))
    except FileNotFoundError as e:
        print('НЕТ ФАЙЛА', f, e); bad += 1; continue
    with tempfile.NamedTemporaryFile('w', suffix='.' + stage, delete=False) as t:
        t.write(body); tn = t.name
    r = subprocess.run(['glslangValidator', '-S', stage, tn], capture_output=True, text=True)
    errs = [l for l in r.stdout.splitlines() if 'ERROR' in l and 'compilation errors' not in l]
    if r.returncode != 0:
        bad += 1
        print('ОШИБКА', os.path.basename(f)); [print('   ', l) for l in errs[:6]]
    else:
        print('ок', os.path.basename(f))
    os.unlink(tn)
print('с ошибками:', bad, 'из', len(files))
