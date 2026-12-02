import re
def tokenize(s):
    return re.findall(r'\(|\)|"(?:\\.|[^"\\])*"|[^\s()]+', s)
def parse(s):
    toks=tokenize(s); pos=0
    def rd():
        nonlocal pos
        t=toks[pos]; pos+=1
        if t=='(':
            l=[]
            while toks[pos]!=')': l.append(rd())
            pos+=1
            return l
        return t
    return rd()
def find_symbol_text(libfile,name):
    s=open(libfile).read()
    i=s.find('(symbol "%s"'%name); assert i>=0,name
    d=0
    for j in range(i,len(s)):
        if s[j]=='(':d+=1
        elif s[j]==')':
            d-=1
            if d==0: return s[i:j+1]
def pins(symtext):
    """return dict unit-> list of (number,name,x,y,angle,length,type)"""
    t=parse(symtext); out={}
    for ch in t:
        if isinstance(ch,list) and ch[0]=='symbol':
            nm=ch[1].strip('"'); u=int(nm.split('_')[-2])
            for p in ch:
                if isinstance(p,list) and p[0]=='pin':
                    at=[q for q in p if isinstance(q,list) and q[0]=='at'][0]
                    ln=[q for q in p if isinstance(q,list) and q[0]=='length'][0]
                    name=[q for q in p if isinstance(q,list) and q[0]=='name'][0][1].strip('"')
                    num=[q for q in p if isinstance(q,list) and q[0]=='number'][0][1].strip('"')
                    out.setdefault(u,[]).append((num,name,float(at[1]),float(at[2]),int(at[3]) if len(at)>3 else 0,float(ln[1]),p[1]))
    return out
