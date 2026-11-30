"""Independent exact reconstruction of Weaver175/v1 equations20--23.

The external exhaustive convergence floor 2^68 is an input, not replayed here.
The recurrence bounds every finite distinct shortcut segment above that floor.
"""
from fractions import Fraction as F
from math import comb
import json

def require(c,m):
 if not c:raise ValueError(m)

def certificate():
 L=512; U=[0]*(L+1); V=[0]*(L+1); M=[0]*(L+1)
 powers=[3**k for k in range(L+1)]
 for n in range(69,L+1):
  all_bins=[comb(n,k) for k in range(n+1)]
  odd_bins=[0]+[comb(n-1,k-1) for k in range(1,n+1)]
  all_candidates=[];odd_candidates=[];mid_candidates=[]
  for b in range(1,13):
   ceiling=((1<<(n-b))+2)*(1<<n)
   threshold=lambda t: next((k for k in range(n+1) if powers[k]*t+powers[n]>=ceiling),n+1)
   k=threshold(1<<n)
   all_candidates.append(n+sum(all_bins[k:])+U[n-b])
   odd_candidates.append(n+sum(odd_bins[k:])+U[n-b])
   mid=threshold(3*(1<<(n-2)))
   mid_candidates.append(n+sum(odd_bins[mid:])+U[n-b])
  U[n]=min(all_candidates);V[n]=min(odd_candidates);M[n]=min(V[n],min(mid_candidates))
 finite=sum((F(2*M[n]+V[n],3*(1<<n)) for n in range(69,L+1)),F())
 lam=F(3,2);chi=F(969,1000)
 require(F(3,4)**513<=F(1,8),'tail offset')
 require(3**63<=2**100,'log ratio')
 require((F(5,4)/chi)**100<=lam**63,'Markov comparison')
 J=F(U[L-1],1<<(L-1))+F(U[L],1<<L);E=F(L+2,1<<L)
 Z=lam**2*chi**(L+1)/(1-chi)
 H=(J+(J/4+Z+E)/(1-F(1,4)))/4+F(3,5)*Z+E
 correction=(finite+H)/3
 bound=F(216449006435109,10**15)
 require(correction<=bound,'published rational bound')
 theta=F(801,1000);v=1/theta;z=(v-1)/(v+1)
 log_lower=2*sum((z**(2*j+1)/(2*j+1) for j in range(24)),F())
 require(bound<log_lower,'strict separation from 801/1000')
 return {'source':'https://rstation.ai/problems/collatz/papers/175/v1','scope':'Exact finite recurrence and rational infinite-tail majorant; not a replay of convergence below2^68 or outside analytic formalizations','floor_exponent_imported':68,'last_exact_dyadic_index':L,'shifts':list(range(1,13)),'upper_bound':str(bound),'computed_bound_decimal_for_display':format(float(correction),'.17g'),'theta':'801/1000','separation_proved_by_positive_log_series':True,'checks':'all exact rational inequalities passed'}

if __name__=='__main__':print(json.dumps(certificate(),indent=2))
