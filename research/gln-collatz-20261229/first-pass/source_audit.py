"""Reproduce the textual audit on a local Git clone. No Lean code is run."""
import collections
import json
import re
import subprocess
import sys

commit='9924a353b78b2920c20fdf585ae0e302d6206451'
if len(sys.argv)!=2:
    raise SystemExit("Use python3 source_audit.py /path/to/gln")
git=['git','-C',sys.argv[1]]
def read(*args):
    return subprocess.check_output(git+list(args))
manifest=json.loads(read('show',commit+':comparator.json'))
print(manifest['solution_module'],len(manifest['theorem_names']),'names')
files=[f for f in read('ls-tree','-r','--name-only',commit).decode().splitlines() if f.endswith('.lean')]
proc=subprocess.Popen(git+['cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
flags=re.compile(rb'\b(sorry|admit|axiom|native_decide)\b')
imp=re.compile(rb'^(?:public |private )?import +([\w.\x80-\xff]+)',re.M)
hits=collections.Counter()
graph={}
nlines=0
for i in range(0,len(files),50):
    block=files[i:i+50]
    proc.stdin.write(''.join(commit+':'+p+'\n' for p in block).encode())
    proc.stdin.flush()
    for path in block:
        size=int(proc.stdout.readline().split()[-1])
        source=proc.stdout.read(size)
        assert proc.stdout.read(1)==b'\n'
        nlines+=source.count(b'\n')
        graph[path[:-5].replace('/','.')]=[k.decode() for k in imp.findall(source)]
        for t in flags.findall(source):
            hits[path=='Challenge.lean',t.decode()]+=1
proc.stdin.close()
assert proc.wait()==0
todo=[manifest['solution_module']]
seen=set()
while todo:
    node=todo.pop()
    if node in seen or node not in graph:continue
    seen.add(node)
    todo.extend(graph[node])
print(len(files),'Lean files,',nlines,'newlines')
print('Token counts by (is challenge, token)',dict(hits))
print('Textually reached',len(seen),'unreached',sorted(set(graph)-seen)[:15])
