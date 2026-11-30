"""Independent physical-winner recurrence, compared with residue optimizers."""
from fractions import Fraction
from functools import lru_cache
import json,sys
from pathlib import Path
from normalized_offset import optimal_offset, inverse_word

def step(n):
 a=3*n+1;e=(a&-a).bit_length()-1;return a>>e,e

def walk(n,q):
 total=0;word=[]
 for _ in range(q):n,e=step(n);total+=e;word.append(e)
 return n,total,tuple(reversed(word))

def layers(z,Q):
 w,s=z,0;out=[]
 for m in range(1,Q+1):
  choices=[]
  for unit in (False,True):
   for e in range(1,5):
    a=(1<<e)*w-1
    if a%3==0 and (not unit or (a//3)%3):
     choices.append((a//3,s+e,unit));break
  for b in range(1,s-m+1):
   y,c=divmod(w,3*(1<<b))
   if not(y>0 and y%2 and 0<c<(1<<b)):continue
   endpoint,total,_=walk(y,m)
   if endpoint==z and total==s-b:choices.append((y,s-b,None))
  candidates=[(Fraction(y,1<<t),y,t) for y,t,k in choices]
  allwin=min(candidates)
  unitwin=min(v for v in candidates if v[1]%3)
  w,s=unitwin[1:]
  out.append((allwin,unitwin))
 return out

@lru_cache(None)
def old_unit(q,r):
 if r%3==0:return None
 if q==0:return Fraction(0),()
 mod=3**q;best=None
 for e in range(1,q+5):
  a=(1<<e)*r-1
  if a%3:continue
  child=old_unit(q-1,(a//3)%mod)
  if child is None:continue
  cand=((1+3*child[0])/(1<<e),(e,)+child[1])
  if best is None or cand[0]>best[0]:best=cand
 return best

count=0
for q in range(1,6):
 for r in range(1,3**(q+1)):
  if r%3==0:continue
  z=r if r%2 else r+3**(q+1)
  allwin,unitwin=layers(z,q)[-1]
  for winner,old in [(allwin,optimal_offset(z,q)),(unitwin,old_unit(q,z%(3**(q+1))))]:
   endpoint,total,word=walk(winner[1],q)
   if endpoint!=z or total!=winner[2] or word!=old[1]:raise RuntimeError((z,q,winner,old,word))
  count+=1
large=[]
for z in [2**127+3,3**70+2,10**40+9]:
 if z%2==0 or z%3==0:continue
 allwin,unitwin=layers(z,8)[-1]
 if walk(allwin[1],8)[2]!=optimal_offset(z,8)[1]:raise RuntimeError('large root')
 large.append(str(z))
print(json.dumps({'scope':'independent classification replay against previous residue DP, including a separately implemented unit-leaf DP','complete_unit_terminal_classes':count,'largest_depth':5,'large_positive_roots':large,'large_depth':8,'passed':True},indent=2))
