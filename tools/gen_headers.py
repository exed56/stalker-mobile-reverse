import re, os, sys, collections
lib=sys.argv[1]
dem=open(f'analysis/{lib}.demangled').read().split('\n')
# parse Class::method(args)
classes=collections.defaultdict(set)
funcs=collections.defaultdict(set)
pat=re.compile(r'^(?P<pre>.*?)\((?P<args>.*)\)(?P<cv> const)?$')
for s in dem:
    if not s: continue
    m=pat.match(s)
    if not m: continue
    pre=m.group('pre')
    args=m.group('args')
    if '::' not in pre: continue
    parts=pre.split('::')
    cls='::'.join(parts[:-1]); meth=parts[-1]
    # skip lambdas / anon
    if 'GLOBAL__N' in cls or '{lambda' in cls or 'anonymous namespace' in cls: continue
    classes[cls].add((meth,args,m.group('cv') or ''))
outdir=f'analysis/{lib}_headers'
os.makedirs(outdir, exist_ok=True)
count=0
for cls, meths in classes.items():
    if len(meths)<3: continue
    ns=cls.split('::')[:-1]
    name=cls.split('::')[-1]
    lines=[]
    lines.append('// Reconstructed from exported symbol table (OpenXRay build, AArch64).')
    lines.append('// Return types are not present in symbols; "auto" is a placeholder.')
    lines.append('')
    for n in ns:
        lines.append(f'namespace {n} {{')
    lines.append(f'class {name} {{')
    lines.append('public:')
    seen=set()
    for meth,args,cv in sorted(meths):
        key=(meth,args)
        if key in seen: continue
        seen.add(key)
        if meth.startswith('~'):
            lines.append(f'    {meth}();')
        elif meth==name:
            lines.append(f'    {name}({args});')
        elif meth.startswith('operator'):
            lines.append(f'    auto {meth}({args}){cv};')
        else:
            lines.append(f'    auto {meth}({args}){cv};')
    lines.append('};')
    for n in reversed(ns):
        lines.append(f'}} // namespace {n}')
    safe=re.sub(r'[^A-Za-z0-9_.-]+','_',cls)
    open(os.path.join(outdir,safe+'.h'),'w').write('\n'.join(lines)+'\n')
    count+=1
print(lib,'headers',count,'classes',len(classes))
