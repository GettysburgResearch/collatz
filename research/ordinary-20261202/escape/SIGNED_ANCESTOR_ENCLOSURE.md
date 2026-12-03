# What every integer signed minus-five ancestor buys at the first positive translate

Use the three ordinary minima \(u,v,w\) and the branch \(w<\min(u,v)\) in [the first-exponent theorem](FIRST_POSITIVE_TRANSLATE.md). Write \(W=w+1\), \(h=v_2(W)\), and \(K=6W-5\). Consider the hypothesis that \(K\) is bad. For \(h\ge14\), that paper already rules out all units except \(w=14,23\bmod27\). On both surviving classes \(v_3(W)=1\).

**Physical exclusion.** If \(h\ge134\), at most 773 of the 39,366 units modulo \(3^{10}\) remain. If \(h\ge191\) and \(h\ge245\), the corresponding counts are 2,130 of 118,098 units modulo \(3^{11}\), and 5,846 of 354,294 units modulo \(3^{12}\). Every removed integer has an actual common future between \(K\) and a positive integer \(y\) for which one of the three original cofactor minima gives a contradiction.

**Limit of this certificate.** On the entire cylinder \(w=23\bmod3^{2500}\) no single integer-intercept signed-ancestor certificate of the following form works uniformly for all sufficiently large \(h,w\). Such a certificate takes one fixed affine pre-exit ancestor with integer signed intercept, uses its fixed dyadic smooth factor and one ternary smooth factor guaranteed by the cylinder, then compares its cofactor with \(w\). The bound exhausts arbitrary integer signed roots and arbitrary winding numbers. It says nothing against a certificate using rational signed intercepts made integral on the chosen ternary cylinder, more ternary digits, a subdivision, an additional good mark, or following the true orbit past its signed exit.

## Classifying the ancestors

Let \(T\) be the shortcut and let the magnitude of a negative integer follow \(S(m)=m/2\) for even \(m\), \(S(m)=(3m-1)/2\) for odd \(m\). Every negative signed ancestor of the cycle \(-5,-7,-10\) has magnitude \(m\ge5\) reaching 5. Use its first arrival \(S^t(m)=5\) with \(o\) odd starts. A positive affine site above this signed ancestor can meet \(K\) on these signed pilots only at slope
\[
 y=aW-m,\quad a=2^n3^b,\qquad n=1+t-3r,\quad b=1+2r-o,
\]
with an integer winding \(r\). Indeed, continue both matching pilot outputs around the 5-cycle to phase 5. Their clocks there differ by whole laps. Equating the two coefficients gives the formula. Conversely, if \(aW\) is integral and \(h+1\ge3\max(r,0)\), then
\[
 T^{t+3\max(-r,0)}y=T^{3\max(r,0)}K .
\]
These trajectories are physical whenever \(y>0\). The initial displacements are divisible by the requisite powers of two since \(n=1+t-3r\).

Choose a shift \(e=-1,0,1\), and write \(m-e=2^d3^j q\) with \(q\) coprime to six. One may normalize to four cases
\[
 (e,d)=(0,0),(1,0),(-1,0),(-1,1).
\]
To see this, advance the site by \(d\) even steps when \(e=0\). For \(e=1\), advance through \(d\) odd steps along the fixed signed pilot \(-1\). For \(e=-1\), advance through \(2\lfloor d/2\rfloor\) steps of the signed pilot \(1,2\). In these cases \(y+e\) respectively acquires the smooth multiplier \(2^{-d},(3/2)^d,(3/4)^{\lfloor d/2\rfloor}\), preserving the actual cofactor. Take \(h\) sufficiently large for these fixed paths. Recompute the first signed arrival at 5 if necessary.

Let \(k\) be guaranteed so that \(3^k\mid y+e\). The direct bound is
\[
 c(y+e)\le\frac{a(w+1)-(m-e)}{2^d3^k}.
\]
A contradiction follows if the right side is less than \(w\), or at most \(w\) for \(e=0,1\). Therefore its leading slope \(a/(2^d3^k)\) must be at most one on an unbounded cylinder. Equality is checked with the constant term and the appropriate strictness.

Put \(\rho=9/8\). The ordinary negative simple-segment estimate in [Paper 196, Theorem 1](https://rstation.ai/problems/collatz/papers/196) gives \(2/3\le 5\,2^t/(m3^o)\le1\). Expanding a shortcut path to its first visit to \(-5\) produces a simple ordinary segment. Any repeated state would close the eventual 5-cycle before that first visit, and every inserted post-odd state is even. Since \(5/6\le m/(m-e)\le5/4\),
\[
 (2/3)\rho^r\ \le\ a/(m-e)\ \le\ (3/2)\rho^r .
\]
This signed distortion bound is the ingredient that removes all search caps.

## Exact finite census at ternary precision \(D\)

The rest of the argument is within either surviving class modulo 27. Integrality forces \(b\ge-1\), whence \(r\ge-1\). If \(k\le j\), the slope condition and the lower distortion bound imply \(q=1\), \(k=j\), \(r\le3\). Also \(j\le b+1\), since otherwise the valuation of \(y+e\) would equal \(b+1<j\). Hence \(o,j\le8\). These primitive cases are tested explicitly.

If \(k>j\), cancellation requires \(j=b+1\). The precision guaranteed by one complete residue class modulo \(3^D\) gives \(k\le b+D\). The floor and distortion bounds give
\[
 2\rho^r q\le3^D.
\]
Thus \(q\le9\,3^D/16\). For each \(q\) compute the largest permissible \(r\), and enumerate \(0\le j\le2+2r_{\rm max}\). There are just four normalized magnitudes. Their first signed path need only be checked up to \(2+2r_{\rm max}-j\) odd inputs. The actual count fixes \(r=(j+o-2)/2\). For this \(a,m,e\), compute the least \(k\) for which the bound works and solve the single linear congruence on \(w\). The physical height used for each accepting row enforces positivity, both true paths, the dyadic factor, and the claimed inequality throughout the cylinder.

The executable [signed_ancestor_census.py](signed_ancestor_census.py) sorts the resulting congruences, removes contained ones, and also independently iterates three positive CRT lifts of every retained witness. Its output rows are \([D',c,h_{\min},m,r,e,t,o]\) for \(w\equiv c\bmod3^{D'}\). At depths 10,11,12, the primitive magnitude counts are 752,848, 2,258,636, and 6,775,836. The corresponding counts of additional minimal cylinders are 127, 316, and 860.

## A surviving cylinder at depth 2,500

For the rational ternary anchor \(w_3=23\), its \(W\) is 24. The noncancellation case was exhausted above. Set \(L=n-d\) in the cancellation case. Since \(j=b+1\), the distortion bounds become
\[
 \tfrac23\rho^r\le\frac{2^L}{3q}\le\tfrac32\rho^r .
\]
It follows that \(L\ge1\) and \(q\le9\cdot2^L/16\). On the anchor,
\[
 y+e=2^d3^{b+1}(8\cdot2^L-q).
\]
If the ternary precision suffices for a cofactor bound, necessarily \(2^L\le3^D\). Write \(8\cdot2^L-q=s3^i\) exactly. Then \(i\ge1\), \(3^{i+1}\ge2^L\), and \(s\) is odd, prime to three, and strictly less than 24. Conversely, for each \(L,s,i\) in these bounds, compute \(q=8\cdot2^L-s3^i\), then enumerate the finite exact interval for \(r\) from the displayed distortion inequalities, with \(r\ge-1\). For \(0\le o\le2+2r\), set \(j=2+2r-o\), test each \(m=2^d3^j q+e\), and compare its first signed arrival with \((L+d-1+3r,o)\). This tests every possible integer-intercept common signed pilot for a paid ancestor on the anchor cylinder. The exact valuation of the anchor may exceed the available precision. The code accepts only guaranteed divisibility.

At \(D=2500\), the largest \(L\) is 3,962. There are 1,991 possible grade and unit pairs after the exact size filter, and 693,896 magnitude/winding/shift checks. None have the required signed first-arrival data. All search bounds, products and trajectory decisions in [check_signed_ancestor_anchor.py](check_signed_ancestor_anchor.py) are integer exact. No inference about a 3-adic representative's positive Collatz trajectory is needed.
