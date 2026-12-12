# An interval exponent of 0.9366 via a two-point inequality

**Proposed written theorem.** Let \(T(x)=(3^{x\bmod 2}x+(x\bmod 2))/2\)
be the shortcut map. Write \(Q_i(x)\) for the number of odd departures
in its first i steps. Use
\[
   \gamma=\log_2 3,\qquad \theta=1/\gamma,\qquad
   \alpha=0.9366,\qquad d=10^{-4}.
\]
For L a positive integer, take **any** progression
\[
  x=a+3^b j,\qquad 0\le j<2^{2L},\quad a\ge0,\quad 0\le b\le CL
\]
with integer parameters and fixed C. Then
\[
 \boxed{\displaystyle
 \#\{j: Q_L(x)\ge(\theta-d)L,\quad Q_{3L}(x)\ge(3\theta-d)L\}
           \ll_C 2^{2\alpha L}.}                                     \tag{1}
\]
In ordinary intervals I of m consecutive positive integers,
put \(L=\lceil (\log_2 m)/2\rceil\). Three counts are \(O(m^\alpha)\)
uniformly in the translation.

* Starts in I never going strictly below half their initial value
  by time \(3L\).
* Distinct pairs \((T^s x,Q_s(x))\) for \(x\in I\), for any common time
  \(s\ge60000 L\).
* Visits to I on any finite simple trajectory. The same bound holds
  on any set of positive integers carried injectively into itself by T,
  including the union of all cycles.

We also obtain a finite barrier count in Section 5. The constants
are ineffective. Positive-power estimates allow isolated exceptions.

The arithmetic separation, suffix charge and interval induction
follow the methods of
[PR 229, FREE](https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/FREE.md)
and [BARRIER](https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/BARRIER.md).
FREE proves 0.939 with a shorter first deadline and a longer
labelled compression time asymptotically. Our change is to keep
**two** source blocks and weight the next parity test directly
in a two-point hypercontractive inequality. The kernel can use an
arbitrary flip of each next bit, depending on the full pair of
lower-bit histories. No independence assumption on the surviving
pair of blocks is needed. The critical scale of two observed blocks
and one test also occurs in
[PR 230, CRITICAL_CRT](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CRITICAL_CRT.md).

## 1. A weighted test under addition

Put
\[
   t=13/9,\quad p=13/11,\quad c=1/p=11/13,\quad r=p-1=2/11.
\]
For nonnegative functions f,g on \(\mathbb Z/2^L\), with the
uniform probability measure, and arbitrary integer h,
\[
 \mathbb E_{u,v} f(u)g(v)t^{Q_L(u+v+h)}
          \le ((1+t)/2)^L\|f\|_p \|g\|_p.                       \tag{2}
\]
The expectation uses two independent uniform residues. A residue
specifies its first L parity bits, by induction through the map.
In fact, adding \(2^i\) preserves the first i bits and flips the
next one since the numerator of the slope is odd. Hence the parity
word is a bijective recoding of the input residue, and bit i of the
test in (2) is bit i of u XOR bit i of v XOR a function of the
lower pairs of bits. The carry and the parity recoding both have
this form.

For one bit, after dividing by \((1+t)/2\), the kernel takes
values \(1\pm r\). With values a,b of f and e,z of g, switch e
and z if necessary. The bilinear form becomes
\[
  \frac{13(ae+bz)+9(az+be)}{44}
  \le \sqrt{D(a,b)D(e,z)},\qquad
  D(a,b)=((a+b)/2)^2+r((a-b)/2)^2,
\]
by Cauchy. The two-point inequality
\[
    D(a,b)\le ((a^p+b^p)/2)^{2/p}
\]
follows by homogeneity, symmetry and continuity from the case
\(a=u^{11}, b=1, u\ge1\). Indeed \(D(u^{11},1)=B(u)/44\)
where \(B(u)=13u^{22}+18u^{11}+13\). The derivative of
\(22\ln(u^{13}+1)-13\ln B(u)\) is
\[
  \frac{286u^{10}(9u^{13}-13u^{11}+13u^2-9)}
       {(u^{13}+1)B(u)}\ge0.
\]
The bracket vanishes at one. Its derivative is
\(13u(9u^{11}-11u^9+2)\), with the new bracket zero at one
and derivative \(99u^8(u^2-1)\).

To induct on L, allow any predictable flips as above. Condition on
the bottom two input bits, one from each variable. Apply induction
to the remaining independent uniform bits, with these two bits fixed
in the histories. Then apply the one-bit bound to the two functions
of the bottom bits given by the conditional p-norms. Their p-norms
are exactly the full norms, proving (2).

## 2. Lifting the source blocks

For a binary word V of length l let \(q(V)\) count its ones, and put
\[
  C_V=\sum_{i:V_i=1}2^i 3^{\#\{j>i: V_j=1\}},
\]
indexing from zero. The affine formula is
\(2^l T^l x=3^{q(V)}x+C_V\) for the actual parity word. At fixed
grade \(q(V)\), the residues \(C_V\bmod 2^l\) distinguish the words
by the parity bijection.

Fix the grades g,h of the first two length-L source blocks A,B, with
\(g\ge (\theta-d)L\). Write \(q=g+h,\ M=3^{q+b}\) and use least
nonnegative residues. Define
\[
 \begin{aligned}
   z&=2^{-2L}3^q a\bmod M,\\
   U_A&=2^{-2L}C_A\bmod 3^{g+b}, & R_A&=3^h U_A,\\
   U_B&=2^{-L}C_B\bmod M, & R_B&=U_B.
 \end{aligned}
\]
Since \(C_{AB}=3^h C_A+2^L C_B\), the state y after the two
blocks satisfies an **integer** identity
\[
    y=R_A+R_B+z+\kappa M.                                        \tag{3}
\]
Only boundedly many integers \(\kappa\) occur for fixed g,h,a,b.
Indeed \(C_{AB}<2^{2L}3^q\), so y ranges in an interval of length at
most \(2M\), and the three residues are all in \([0,M)\).
Each pair A,B comes from exactly one j by the odd stride and the
parity bijection.

For V equal to A or B fix also a suffix attaining
\[
  E_V=\max_{w\text{ suffix of }V}\{\gamma q(w)-|w|\}
\]
including the empty suffix. Fix its length k and grade l, breaking
ties by the least k. Then \(E_V=\gamma l-k\) and
\(0\le C_V\le L2^{L+E_V}\), by estimating each summand.
All fixed data for the two words have polynomially many choices.

With \(\epsilon=2\cdot10^{-4}\), the multiplicity of each
\(R_V\bmod 2^L\), within these fixed data, is
\[
                      O_C(L2^{E_V+\epsilon L}).                  \tag{4}
\]
To see this, write \(2^s U_V=3^m D_V+C_V\), taking
\((s,m)=(2L,g+b)\) or \((L,q+b)\) respectively. Two entries
in one residue have \(2^L\mid\Delta U_V\). Their difference gives
\[
 P-Q=\Delta C_V,\qquad
 P=2^s\Delta U_V,\qquad Q=3^m\Delta D_V,\qquad
                  |P|,|Q|\ll 2^s 3^m .
\]
If \(0<|P-Q|<2^{(1-\epsilon)L}\), both coordinates are nonzero
since \(\gamma m\ge (1-\gamma d)L\) and \(\epsilon>\gamma d\).
Use the forms \(P,P-Q\) at infinity and the coordinate forms at
two and three. Their product of local absolute values is
\[
     \ll 2^s 3^m 2^{(1-\epsilon)L}2^{-s-L}3^{-m}=2^{-\epsilon L}.
\]
Dividing by the common gcd cannot increase that product by the
product formula. The height is at most \(2^{O_C(L)}\). Thus
[Schlickewei's p-adic Subspace Theorem, Evertse Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1)
leaves finitely many rational lines. On any eligible line
\(|P-Q|/|P|\) is a fixed positive constant, impossible as
\(|P|\ge 2^{s+L}\). For all sufficiently large L the distinct
offsets in one residue are therefore spaced by at least
\(2^{(1-\epsilon)L}\). This proves (4).

## 3. Charging the suffix and the test

Let \(f_V\) be the counting function of the residues
\(R_V\bmod 2^L\) within their fixed data. Put \(g_V=q(V)\).
By (4) and the total number of available words,
\[
 \begin{aligned}
 t^{g_V}\|f_V\|_p
 &\ll_C L^{1-c}2^{-cL+(1-c)\epsilon L}2^{(1-c)E_V} t^{g_V}
  \left(\binom{L-k}{g_V-l}\binom{k}{l}\right)^c\\
 &\ll_C L^{1-c}2^{-cL+(1-c)\epsilon L} A^{L-k} B^k,
 \end{aligned}
\]
where
\[
 A=(1+t^{1/c})^c,\qquad
 B=2^{-(1-c)}(1+(t\,3^{1-c})^{1/c})^c.
\]
The first line uses \(\sum f_V^p\le \|f_V\|_\infty^{p-1}\sum f_V\).
The second applies the binomial theorem on the two parts separately.
This charge works even for a suffix with large positive excess.

For fixed data including \(\kappa\), sum the weights
\(t^{g+h+Q_L(y)}\) over pairs. Dropping the restriction that
\(\kappa\) be the correct carry can only enlarge this sum if the
test is applied to the right hand side of (3). Equation (2) gives
the upper bound
\[
   2^{2L} ((1+t)/2)^L
       t^g\|f_A\|_p t^h\|f_B\|_p.
\]
A pair passing (1) has weight at least \(t^{(3\theta-d)L}\).
Up to polynomial factors the resulting exponent per \(2L\) is
\[
 \frac{2(1-c)(1+\epsilon)+\log_2(11/9)
              -(3\theta-d)\log_2 t+2\log_2\max(A,B)}{2}
       < 0.9366.                                                  \tag{5}
\]
In detail, \(t^{13/11}<1.54433\) and
\((9 t^{13})^{1/11}<1.88577\).
The binary logarithms of 2.54433 and 2.88577 are below
\(2060/1529\) and \(4937/3229\), respectively. These imply
\(\log_2\max(A,B)<1.140012\). Use also
\(\theta>971/1539\), \(\log_2 t>991/1868\) and
\(\log_2(11/9)<229/791\). The strict margin absorbs the
polynomial number of choices, proving (1).

## 4. Uniform intervals and compression

Enlarge the interval to size \(2^{2L}\). For a start \(x>3L\)
staying at least \(x/2\) through time \(3L\), at either test
time i,
\[
 -1\le \log_2(T^i x/x)=\gamma Q_i-i+
    \sum_{j<i:\ T^j x\text{ odd}}\log_2(1+1/(3T^j x))
              \le \gamma Q_i-i+\frac{2i}{3x\ln 2}.
\]
Thus (1) applies for large L. The omitted \(O(L)\) starts and
bounded scales are harmless since \(2^{2L}\le4m\).

Write \(G_L\) for the maximum number of distinct labelled pairs
from such enlarged intervals at time \(60000L\). Their count
cannot increase at later times. Group those failing one of the
two tests by the failed time i and grade q there, at most
\(O(L)\) choices. The diameter of the possible states for a
group is at most
\[
    2^{2L}3^{-dL}+(3/2)^{3L}< 2^{2L'},\qquad
    L'=\lfloor(1-1/20000)L\rfloor
\]
for sufficiently large L. This follows from the affine formula
and \(C_V\le3^i\) by setting all bits to one. The first term has
exponent \((2-\gamma d)L\) and the second has exponent below
\(1.76L\). The previous grade is fixed and
\(60000L-i\ge60000L'\). Consequently
\[
        G_L\le C_1 2^{2\alpha L}+C_2 L G_{L'}.
\]
Induction gives \(G_L\ll 2^{2\alpha L}\) since
\(C_2 L2^{-2\alpha(L-L')}\to0\).
On a finite simple trajectory omit at most the last \(60000L\)
dates. All the other visits in I give distinct states at that
common delay. For a set mapped injectively into itself, all
common-time images are distinct without omitting any.

## 5. A finite lower barrier

For integers \(1\le N\le M\), the number of
\(x\in[2^M,2^{M+1})\) staying at least \(2^N\) for the first
\(40000 M\) steps, including the endpoint, is
\[
                  O(M^2 2^{M-0.0634N}).                           \tag{6}
\]
Here are the details of the BARRIER argument with (1).
For rank \(m=\lfloor\log_2 x\rfloor\) put
\(D=\lceil m/20000\rceil\), \(l=\lceil m/2\rceil\).
Call a start bad if it does not reach a value at most \(2^{m-D}\)
by time \(3l\). Then the two grades at times \(i=l,3l\)
are at least \(\theta(i-D-2)\) for large m by the logarithmic
estimate above, with all intermediate values above \(2^{m-D}\).
Since \(\theta(D+2)\le d l\) eventually, the number of bad
points of rank m is \(O(2^{\alpha m})\) by (1).

Assume \(N\ge4\). From a good point stop at the first such
lower value and repeat until bad or below the barrier. Each new
rank is at most \((1-1/20000)m\) and each stage costs at most
\(2m\) steps. The total cost is at most \(H=40000M\).
Thus every counted start reaches a bad point y of rank
\(r\in[N,M]\) at some \(i\le H\), with all earlier states at
least \(Y=2^r\) by first passage.

If \(H>2^N\), (6) is trivial. Otherwise fix y and i.
In \(2^i y=3^q x+C_V\), each odd contribution to \(C_V\)
multiplied by \(3Y\) is at most \(2^i y\), by the affine formula
from that departure. So \(C_V\le i2^i y/(3Y)\le 2^i y/3\).
Putting \(X=2^M\) gives
\(3^q X\le 2^i y<3^{q+1}X\), which determines q. Two such
starts differ by at most \(i X/Y\) by subtracting their affine
equations. Summing the fiber bound over i and bad targets gives
\[
   \ll \sum_{r=N}^M 2^{\alpha r}\sum_{i=0}^H(1+i2^{M-r})
       \ll M^2 2^{M-(1-\alpha)N}.
\]
Bounded N is immediate.

## Verification boundary

[DynamicsTwoblock.lean](DynamicsTwoblock.lean) checks the one-bit
bilinear estimate, the normalized two-point inequality in logarithms
for \(u\ge1\), and exact power and rational comparisons in (5).
The tree induction, Subspace Theorem argument, counting and
consequences are written proofs.
