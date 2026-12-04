import sys,os,re,glob
def table(root, iface):
    p=iface.replace('.','/')+'$Stub.smali'
    for f in glob.glob(os.path.join(root,'smali*',p)):
        return {int(m.group(2),16):m.group(1) for m in re.finditer(r'\.field static final (?:[\w-]+ )*TRANSACTION_(\w+):I = (0x[0-9a-f]+)',open(f).read())}
iface=sys.argv[1]; n=int(sys.argv[2])
a=table('/tmp/a13/fw51',iface); b=table('/tmp/a13/f9d',iface)
for c in range(1,n+1):
    x=a.get(c,'-'); y=b.get(c,'-'); print(f'{c:3} {"  " if x==y else "!!"} guest {x:40} host {y}')
