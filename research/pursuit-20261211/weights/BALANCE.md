# An invariant distribution for the parity profile

**PROPOSED written theorems.** Use \(e(x)=\exp(2\pi i x)\),
\(T(2x)=x,\ T(2x+1)=3x+2\), and \(S_s=2Q_s-s\), where
\(Q_s\) counts odd departures through s steps. Take \((R,Z)\)
from the joint stationary affine law on the positive real line
and the ternary integers, with fair branches \(x/2,(3x+1)/2\).
Write f for the specified real density.

For integer d, let \(Y_d\) be the least element strictly above R
of the lattice
\[
     \{y\in\mathbb Z:y\equiv Z\pmod{3^d}\}\quad(d\ge0),
           \qquad 3^d\mathbb Z\quad(d<0).
\]
On the unit circle let \(h_d\) be the law of
\(g_d=(Y_d-R)/3^d\), and let du denote uniform mass. Then
\[
  \boxed{\quad
    \sum_{d\in\mathbb Z}(h_d-du)=0,\qquad
    B=\sum_{d\in\mathbb Z} d(h_d-du),\qquad
                     2_* B=3_* B=B .\quad}                        \tag{1}
\]
Here \(a_*\) means pushforward by multiplication by a.
These equalities hold on intervals and smooth tests. We use a
distribution with continuous primitive, with **no assertion of
finite variation**. In fact for any interval I of length h,
\[
               |B(I)|\ll h\log^2(2/h).                            \tag{2}
\]
With Fourier coefficients defined using negative exponents, every
nonzero frequency has the form \(l=2^a3^b c\), where \(a,b\ge0\)
and \(\gcd(c,6)=1\), and
\[
               \widehat B(l)=-G_c/2.                              \tag{3}
\]
The \(G_c\) are the profile constants of
[Wren and Weaver, Paper 95 v2](https://rstation.ai/problems/collatz/papers/95).
Thus (1) gives a common distribution for all these constants,
with the frequencies repeated in both multiplicative directions.

The singularity at zero has two different tests. Put
\(\gamma=\log_2 3,\ \mu=1-\gamma/2\).
For each positive component C (two paths in a component meet,
possibly at different times), take a representative \(z_C\),
let \(h_C\) here denote its ordinary density, and put
\[
 p_C=2(1-\mu)\sum_{x\in C,\ x\ {\rm odd}} f(x)+\mu h_C .
\]
These weights are positive and sum to one. For every fixed
\(0\le a<b\), let \(I_n=2^{-n}[a,b]\). Then
\[
 \boxed{\quad
 \frac{B(I_n)}{|I_n|}
  =\frac{1}{4(1-\mu)}
      \sum_C p_C\sum_{s=1}^n S_s(z_C)+o(n^2).
       \quad}                                                       \tag{4}
\]
In particular the following are equivalent.
* Every positive start reaches 1.
* \(\liminf_n B(I_n)/(n^2|I_n|)\le0\).
* \(B(I_n)=o(n^2|I_n|)\).

In the other orientation,
\[
          \liminf_n \frac{B(-I_n)}{n^2|I_n|}>0                       \tag{5}
\]
unconditionally. So the scale of (2) is sharp.

### Relation to earlier tests and inputs

The tests at the two sides of zero, including the detection of one
positive counterexample, come from
[PR229, Profile](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/symbolic/Symbolic63Profile.md),
[Octave](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/OCTAVE.md)
and [Meshes](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/symbolic/Symbolic63Meshes.md).
We give the invariant extension, a raw-time expansion using f
alone, and a direct calculation on general one-sided intervals.
The new expansion is also useful for estimating the joint energy
of the constants.

We use the proposed
[real density theorem](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md)
and the uniform mesh estimate
[Sections (14)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/symbolic/Symbolic63Singular.md).
Thus f is zero on the nonpositive axis, positive on the positive
axis, continuous at positive integers and \(\ll(1+x)^{-2}\) there
and throughout \(x>0\). Also
\(\sum_{x>0,\ x\ {\rm odd}} f(x)=1/2\) by
[Diagonal (4)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DIAGONAL.md).
We use the interval transport in [Windows §1](WINDOWS.md)
and, for (4), the component density conclusions of
[PR229, Critical (2), (9)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/pointwise/Pointwise63Critical.md).
All dependencies include the outside inputs in those proofs.

## 1. A density expansion by raw date

For \(k\ge0\), on \(0<u<1\) we have
\[
 h_{-k}(u)=3^{-k}\sum_{x\ge1} f((x-u)/3^k)
            =1+O_A((1+k)^{-A}).                                   \tag{6}
\]
Use the indicated version of the density on the left. For the
bound compare the mesh with its integral using Sections (14),
including the cell that meets zero.

For \(d\ge1\), another density formula is
\[
 h_d(u)=\sum_{s\ge1}\sum_{x>0,\ x\ {\rm odd}}
                  {\bf1}_{Q_s(x)=d}\,f(x-2^s u).                   \tag{7}
\]
To see it, peel the stationary series from the outside through
its d-th one, say at date s in that reading order. In chronological
order these s bits have first bit 1, d ones in all, and affine
map \((3^d x+c)/2^s\) on both coordinates. Each such word
has probability \(2^{-s}\). For an integer y with
\(y\equiv Z\pmod{3^d}\), undoing this word yields
\(x=(2^s y-c)/3^d\), an integer. At each inverse odd branch
the needed divisibility by three follows from the remaining
congruence. At positive y both inverse branches that are legal
give positive integers. The resulting x is odd, with
\(Q_s(x)=d\), and conversely every such x determines a unique
word and \(y=T^s x\). For a fresh real tail r the requirement
\(0<y-R<3^d\) is \(0<x-r<2^s\), selecting the nearest upper
lift. The variable u is then \((x-r)/2^s\) and the Jacobian
cancels the word probability. All excluded boundaries are null.
This proves (7).

For an interval \(I=[a,b]\subset[0,1]\) define
\[
    m_{s,I}(x)=\frac1{2^s|I|}\int_{x-2^s b}^{x-2^s a} f(t)\,dt,
    \qquad
    V_{s,I}(d)=\sum_{x>0,\ x\ {\rm odd}}
                         {\bf1}_{Q_s(x)=d}m_{s,I}(x).
\]
In particular \(V_{s,[0,1]}\) has mass \(1/2\) and, conditional
on that mass, is the law of \(1+\operatorname{Bin}(s-1,1/2)\)
by complete periods among odd inputs.
If \(s\ge4\log_2(2/|I|)\), then
\[
             \sum_d |V_{s,I}(d)-V_{s,[0,1]}(d)|\ll_A s^{-A}.       \tag{8}
\]
Indeed, for each t in the integral the inputs x lie in a translate
of an interval of length \(2^s|I|\ge2^{3s/4}\).
Their odd fraction differs from one half by exponentially little.
After taking their first odd step, remove the trit restriction
as in Windows §1. Run the synthetic walk on the remaining dates.
The initial log width after the first step is at least
\(3s/4-O(1)\), and the mean loss per date is only \(\mu\).
Except with exponentially small probability the log width stays
above \(s/4\) by the maximal bound for fair signs. The total
transport cost is smaller than any fixed inverse power after
increasing the exponent. All estimates are uniform in t.

For smaller s we have \(\sum_d V_{s,I}(d)\ll1\) by the
inverse-square envelope summed over all x at each u.
By (7), for \(d\ge1\),
\[
      h_d(I)/|I|-1
                 =\sum_{s\ge1}(V_{s,I}(d)-V_{s,[0,1]}(d)).
\]
The resulting double series is absolutely convergent even with a
factor d, since \(d\le s\). Its sum of absolute values with this
factor is \(O(\log^2(2/|I|))\). This proves convergence on
intervals and (2), using also (6). For smooth tests one can
integrate the primitives by parts. In particular the s and d
sums with the subtractions may also be interchanged on smooth
tests by the same absolute bound on primitives.

## 2. Balance under both multipliers

Pointwise off null sets,
\(3g_d=g_{d-1}\bmod1\). On applying a new independent fair
affine bit e to the stationary pair, the new coordinate satisfies
\[
                        2g'_d=g_{d-e}\bmod1.
\]
In fact the image of the old lift at \(d-e\) belongs to the
new lattice if its parity is e. Otherwise first add \(3^{d-e}\)
to that lift, with parity computed on odd-denominator rationals.
In either case the normalized gap after the step lies in \([0,1]\).
Consequently \(3_*h_d=h_{d-1}\) and
\(2_*h_d=(h_d+h_{d-1})/2\). Denote the first series of (1)
by A. Both multipliers preserve it.

Let \(\psi(t)=\mathbb E e(tR)\). For odd l the contribution
of \(d\le0\) to \(\widehat A(l)\) is
\[
             \sum_{k\ge0}\psi(3^k l)=\tfrac12\psi(l/2).
\]
Indeed \(2\psi(t)=\psi(t/2)+e(t/2)\psi(3t/2)\) by stationarity.
Telescope at odd t and use the Riemann–Lebesgue lemma.
The contribution of \(d\ge1\) is
\[
  \sum_{s\ge1}\psi(l/2^s)\,2^{-s}
      \sum_{x\ {\rm odd}\bmod 2^s} e(-l x/2^s)
                       =-\tfrac12\psi(l/2).
\]
Indeed at a fixed real tail t the interval \((t,t+2^s]\)
selects one representative of each residue in (7). Only
\(s=1\) survives at odd l. This proves vanishing at all odd
frequencies, hence all nonzero frequencies by doubling.
The mean is zero. Since the continuous primitive is constant
by Fourier uniqueness, A vanishes also on every interval.
Reindexing the weighted series now yields
\(3_*B=B+A\), \(2_*B=B+A/2\), proving (1).

For the normalization in (3), write
\(C_d(l)=\mathbb E[(-1)^{Y_d}e(-lg_d/2)]\) for odd l,
where the exponent of minus one uses parity.
This is precisely the expectation in Profile (3), since an
even lift differs from \(Y_d\) by a multiple of \(3^d\)
with that parity. The choice between the two lifts in the update
above gives
\[
             \widehat h_d(l)=\tfrac12(C_d(l)-C_{d-1}(l)).
\]
The tails of \(C_d(l)\) at fixed odd l are smaller than every
power by Profile §3. Sum with weight d and use (1) to get (3).
An alternative formula for every \(l\ne0\) that uses only
the real marginal is
\[
 \widehat B(l)=
 -\sum_{k\ge1} k\psi(3^k l)+
 \sum_{s\ge1}\psi(l/2^s)\,2^{-s}
    \sum_{x\ {\rm odd}\bmod2^s} Q_s(x)e(-l x/2^s).                 \tag{9}
\]
This follows as for A, retaining the d weight.

## 3. The signs at the ordinary endpoint

First fix \(0<a<b\) and take \(I=I_n\). By (6)–(8), for
a sufficiently large fixed K, the normalized value \(B(I)/|I|\)
is
\[
       \sum_{s=1}^{\lfloor Kn\rfloor}
       \left(\sum_{x>0,\ x\ {\rm odd}}Q_s(x)m_{s,I}(x)
                          -\frac{s+1}4\right)+O(1).               \tag{10}
\]
For \(s\le n\), as \(n-s\to\infty\) the weights on x
converge to \(f(x)\) in sum norm. Use continuity at the
integers and the inverse-square envelope. As
\(\sum_{x\ {\rm odd}}f(x)=1/2\), these s together contribute
\[
             \tfrac12\sum_{s=1}^n\sum_{x>0,\ x\ {\rm odd}}
                              f(x) S_s(x)+o(n^2).                 \tag{11}
\]
All sums here use the actual positive starts.

For \(s>n\), put \(k=s-n\). The weights are within
\(O_{a,b}(2^{-k/2})\) in sum norm of half the uniform law
on odd inputs in \([2^k a,2^k b]\), for sufficiently large k.
Indeed before the restriction to odds this is a translate by R
of the interval, with weight the reciprocal of its length.
Use \(\mathbb E\sqrt R<\infty\) for the boundary loss and
round the endpoints. Thus these s contribute
\[
                \tfrac14\sum_{n<s\le Kn}\mathbb E_{k} S_s
                                +o(n^2),                          \tag{12}
\]
where \(\mathbb E_k\) denotes that odd population. Any fixed
number of small k can be omitted.

Define the 1-Lipschitz function
\(F(t)=\sum_C h_C S_t(z_C)\) at nonnegative integers, with
linear interpolation. We claim that uniformly for \(s\le Kn\)
in (12), as \(k\to\infty\),
\[
                   \mathbb E_k S_s=F((s-k/\mu)_+)+o(n).           \tag{13}
\]
First take the odd step and remove the trit restriction using
Windows §1, costing \(o(n)\) in the mean. The new log width is
\(k+O_{a,b}(1)\). Stop synthetic transport when this width
in logs first falls below a fixed large L or the remaining time
runs out. The error is \(O_A(s L^{-A})\), since each continuing
step costs \(O_P(s u_j^{-P})\) at log width \(u_j\) and the
expected visits to any unit strip are uniformly bounded by
the strict negative drift as in Windows §5. The stopped
synthetic sign sum has mean zero.

The time left at the stop differs from \((s-k/\mu)_+\) by
\(O_{a,b}(L+1+\max_{j\le s}|W_j|)\), using the log width
formula, also if time ran out. The mean cost of this difference
is \(O_{a,b}(L+1+\sqrt s)\). At a width stop the population
is in an interval obtained by scaling \([a,b]\) with both
endpoints comparable to \(2^L\). The class probabilities
converge to \((h_C)_C\) in sum norm uniformly over such scales
as L grows. Use the ordinary local density on each fixed class
and that the limiting probabilities sum to one. For fixed L
the possible ordinary inputs form a finite set. A path in C
has all its partial sign sums within a fixed bound of those
of \(z_C\), since the paths meet. The maximum associated
error for this finite set is \(O_{a,b,L}(1)\).
If time ran out the term F at zero is zero. These estimates
give (13), taking n large and then L large.

For \(K>1/(1-\mu)\), the sum in (12) using (13) is
\[
         \frac{\mu}{4(1-\mu)}\sum_{t=1}^n F(t)+o(n^2).
\]
Use the constant slope \(-(1-\mu)/\mu\) before the positive
part cuts off and the Lipschitz bound for the integral
comparison. In (11) one may also replace \(S_s(x)\) by
\(S_s(z_C)\) on its component at cost \(o(n^2)\).
First truncate the summable weights, then use the fixed
comparison on the finite set. This proves (4).

## 4. The opposite orientation and a zero endpoint

For \(-I_n\) use (10) in the interval translated by 1.
Subtract \(2^s\) from x there, retaining the parity and the
exact count through s. The new x ranges over signed odd
integers, in the interval obtained by adding R to
\([-2^{s-n}b,-2^{s-n}a]\). For large n all translated-back
positive labels before subtracting \(2^s\) are indeed positive
since \(2^{-n}b<1\). Formula (11) is unchanged by continuity
of f at the positive integers and its vanishing on the
nonpositive side. The population in (12) now uses negative
odd integers. The same synthetic stopping argument gives
\(\mathbb E_k S_s\ge-o(n)\) as \(k\to\infty\).
Indeed at a width stop the input y is negative of size
\(O_{a,b}(2^L)\) and, for all t,
\[
                 S_t(y)\ge(2/\gamma-1)t-(2/\gamma)\log_2|y|.
\]
Use \(1\le|T^ty|\le3^{Q_t(y)}2^{-t}|y|\).
Moreover for \(0<k\le \mu n/(2(1-\mu))\) the same inequality
at the original y gives \(S_s(y)\gg n\), uniformly for large n.
This gives (5) once (11) is known to have nonnegative
normalized lower limit.

For each fixed positive y eventually on the pair, the sums
\(S_t(y)\) are bounded. For any other fixed positive y,
\(S_t(y)\ge t/7-O_y(1)\) as in Windows §5. This proves
the required assertion for (11) by summability and
\(|S_t|\le t\). It also proves the equivalence following (4),
since every nonempty positive component has positive weight.
Finally if \(a=0\), first replace it by a fixed small
\(a'>0\), and use (2) to bound the omitted normalized
contribution, after division by \(n^2\), by \(O(a'/b)\)
in the limit. Let \(a'\downarrow0\). The lower bound for
the negative orientation can be taken independent of \(a'\)
in this step, by the same displayed range of k.

**Open point.** Invariance of a distribution with a continuous
primitive does not supply the upper estimate in (4).
In particular, a rigidity assertion for invariant probability
measures cannot be applied to B on the evidence given here.
The needed bound at the positive side of zero remains open.
