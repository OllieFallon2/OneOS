import sys,os,re,glob
def method(root, cls, name):
    fs=glob.glob(os.path.join(root,'smali*',cls.replace('.','/')+'.smali'))
    if not fs: return None
    s=open(fs[0]).read()
    m=re.search(r'\.method [^\n]*\b'+name+r'\(([^\n]*)\n(.*?)\.end method',s,re.S)
    if not m: return None
    calls=re.findall(r'invoke-\w+(?:/range)? \{[^}]*\}, (L[\w/$]+;->\w+)\(',m.group(2))
    return [c.split('/')[-1] for c in calls if 'Parcel;->' in c or 'Parcelable' in c or 'writeTo' in c or 'createFrom' in c or 'read' in c.split('->')[1][:4] or 'write' in c.split('->')[1][:5]]
for spec in sys.argv[1:]:
    cls,name=spec.split(':')
    a=method('/tmp/a13/fw51',cls,name); b=method('/tmp/a13/f9d',cls,name)
    print('=====',spec, 'SAME' if a==b else 'DIFFERENT')
    if a!=b:
        print('  guest:', a); print('  host :', b)
