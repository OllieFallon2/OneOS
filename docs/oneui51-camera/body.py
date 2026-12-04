import sys,os,re,glob
root,cls,name=sys.argv[1:4]
fs=glob.glob(os.path.join(root,'smali*',cls.replace('.','/')+'.smali'))
s=open(fs[0]).read()
m=re.search(r'(\.method [^\n]*\b'+name+r'\([^\n]*\n.*?\.end method)',s,re.S)
for l in m.group(1).split('\n'):
    l=l.strip()
    if not l or l.startswith('.line') or l.startswith('.param') or l.startswith('.end param') or l.startswith('.annotation') or l.startswith('.local'): continue
    print(l)
