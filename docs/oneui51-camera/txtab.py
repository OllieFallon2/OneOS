import sys,os,re,glob
def table(root, iface):
    p=iface.replace('.','/')+'$Stub.smali'
    for f in glob.glob(os.path.join(root,'smali*',p)):
        t={}
        for m in re.finditer(r'\.field static final (?:[\w-]+ )*TRANSACTION_(\w+):I = (0x[0-9a-f]+)',open(f).read()):
            t[m.group(1)]=int(m.group(2),16)
        return t
    return None
g,h=sys.argv[1],sys.argv[2]
for iface in sys.argv[3:]:
    a=table(g,iface); b=table(h,iface)
    if a is None or b is None: print(iface,'guest' if a is None else '', 'host' if b is None else '', 'MISSING'); continue
    same=[n for n in a if b.get(n)==a[n]]
    moved=[(n,a[n],b[n]) for n in a if n in b and b[n]!=a[n]]
    gone=[n for n in a if n not in b]; new=[n for n in b if n not in a]
    print(f'{iface}: guest {len(a)} host {len(b)} same {len(same)} renumbered {len(moved)} guest-only {len(gone)} host-only {len(new)}')
    open(f'/tmp/cam/{iface}.diff','w').write('\n'.join([f'MOVED {n} {x}->{y}' for n,x,y in moved]+['GUESTONLY '+n for n in gone]+['HOSTONLY %s %d'%(n,b[n]) for n in new])+'\n')
