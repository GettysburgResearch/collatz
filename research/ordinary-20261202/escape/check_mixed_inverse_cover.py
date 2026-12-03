import sys,json
def run(D,T,data):
 p3=[3**i for i in range(D+3)]
 inv=[pow(2,-j,p3[-1]) for j in range(T+3)]
 shelves=[set() for _ in range(D+1)]
 def known(l,r):
  return any(r%p3[j] in shelves[j] for j in range(l+1))
 def add(l,r):
  if known(l,r):return
  shelves[l].add(r)
  while l>0:
   t=r%p3[l-1]
   if any(t+i*p3[l-1] not in shelves[l] for i in range(3)):break
   for i in range(3):shelves[l].remove(t+i*p3[l-1])
   l-=1;r=t;shelves[l].add(r)
  return True
 old=json.load(open(data)); rem=set(old['remaining']); od=old.get('D',old.get('depth'))
 for a in range(p3[od]):
  if a not in rem:add(od,a)
 counts=[0,0];rows=[]
 def residue(s,t,b):
  # 3^s divides 2^t (6w+1)-b; return implied w modulo 3^(s-1).
  if s==0:return 0
  c=(b*inv[t]-1)%p3[s]
  if c%3:return None
  return (c//3*inv[1])%p3[s-1]
 def visit(t,o,B,ks):
  l=max(0,o-1)
  r=residue(o,t,B)
  if r is None or known(l,r):return
  counts[0]+=1
  z=2**t
  if o and 18*z<16*p3[o]:
   # y=(z*(6w+1)-B)/3^o < (16w+1)/3 for w>=16383.
   if (16*p3[o]-18*z)*16383>3*(z-B)-p3[o] and add(l,r):
    rows.append((l,r,ks,'size'));counts[1]+=1
   if known(l,r):return
  for e in (0,1,-1):
   c=5*z+B-e*p3[o]
   d=(c&-c).bit_length()-1
   if d<0 or d>15+t:continue
   den2=2**d
   s=o
   while den2*p3[s]<=6*z and s<=D:s+=1
   if s>D+1 or den2*p3[s]<=6*z:continue
   rr=residue(s,t,B-e*p3[o])
   if rr is None:continue
   lev=max(0,s-1)
   if (den2*p3[s]-6*z)*16383<=z-B+e*p3[o]:continue
   if add(lev,rr):rows.append((lev,rr,ks,('core',e,d,s-o)));counts[1]+=1
  if o>=D+1 or known(l,r):return
  for k in range(1,T-t+1):
   visit(t+k,o+1,B*2**k+p3[o],ks+(k,))
 visit(0,0,0,())
 # Eliminate possible stale descendants underneath newly covered parents.
 total=sum(p3[D-l] for l,s in enumerate(shelves) for c in s
           if not any(c%p3[j] in shelves[j] for j in range(l)))
 print('D T nodes proofs residues remaining of units',D,T,*counts,p3[D]-total,2*p3[D-1],flush=True)
 if len(sys.argv)>4:
  out={'D':D,'T':T,'initial':data,'rows':rows}
  if D<=13:out['remaining']=[a for a in range(p3[D]) if not known(D,a)]
  json.dump(out,open(sys.argv[4],'w'))
 return rows
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),sys.argv[3])
