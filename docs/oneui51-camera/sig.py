import sys,os,re,glob
def table(root, iface):
    base=iface.replace('.','/')
    st=glob.glob(os.path.join(root,'smali*',base+'$Stub.smali'))[0]
    pr=glob.glob(os.path.join(root,'smali*',base+'$Stub$Proxy.smali'))[0]
    codes={m.group(1):int(m.group(2),16) for m in re.finditer(r'\.field static final (?:[\w-]+ )*TRANSACTION_(\w+):I = (0x[0-9a-f]+)',open(st).read())}
    sigs={}
    for m in re.finditer(r'\.method public (?:[\w-]+ )*(\w+)(\([^)]*\)\S+)',open(pr).read()):
        if m.group(1) in codes: sigs[m.group(1)]=m.group(2)
    return codes,sigs
iface=sys.argv[1]
gc,gs=table('/tmp/a13/fw51',iface); hc,hs=table('/tmp/a13/f9d',iface)
for n in sorted(set(gc)|set(hc), key=lambda n:(gc.get(n,99),hc.get(n,99))):
    st = 'SAME ' if gs.get(n)==hs.get(n) else ('GONLY' if n not in hc else 'HONLY' if n not in gc else 'DIFF ')
    print(f'{st} {n:42} g{gc.get(n,"-"):>3} h{hc.get(n,"-"):>3}')
    if st=='DIFF ': print('        g',gs.get(n)); print('        h',hs.get(n))
